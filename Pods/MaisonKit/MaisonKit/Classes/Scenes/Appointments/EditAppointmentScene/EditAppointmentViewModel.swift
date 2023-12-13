//  Copyright © 2023 LVMH. All rights reserved.

import Foundation
import Biodag
import Combine

final class EditAppointmentViewModel: BaseAppointmentFormViewModel {

    private let onDismiss: () -> Void
    @Published private(set) var isEnabled: Bool = false
    private let onEditAppointment: (_ previousData: AppointmentDetailsDisplayable) -> Void
    private var cancellables = Set<AnyCancellable>()

    init(appointmentID: String,
         onDismiss: @escaping () -> Void,
         onEditAppointment: @escaping (_ previousData: AppointmentDetailsDisplayable) -> Void,
         onFinishCancelAppointment: @escaping () -> Void,
         router: GenericFormRouter) {
        self.onDismiss = onDismiss
        self.onEditAppointment = onEditAppointment

        super.init(appointmentID: appointmentID,
                   isReadOnly: false,
                   router: router)
        super.onFinishCancelAppointment = onFinishCancelAppointment

        self.defineInitFieldsPublisher()
        self.observeFieldsToReload()
        self.observeFieldsChanges()
    }

    private func defineInitFieldsPublisher() {
        self.$displayable.sink { [weak self] result in
            guard let self else { return }
            switch result {
            case .waiting:
                self.page = .waiting
            case .loading:
                self.page = .loading(self.data.value.getPage(allowClient360Navigation: false, allowEditAdvisor: self.canEditCA))
            case .found(let displayable):
                self.data.send(AppointmentFormData(from: displayable))
                self.page = .found(self.data.value.getPage(allowClient360Navigation: false, allowEditAdvisor: self.canEditCA))
                self.rules = self.getFormRules()
            case .failed(let error):
                self.page = .failed(error)
            }
        }
        .store(in: &self.cancellables)
    }

    private func observeFieldsToReload() {
        self.$loadingFields
            .receive(on: DispatchQueue.main)
            .filter { !$0.isEmpty }
            .sink { [weak self] fieldsToLoad in
                if fieldsToLoad.contains(AppointmentFormData.FieldID.advisor) {
                    self?.fetchAdvisorOptions()
                }
                if fieldsToLoad.contains(AppointmentFormData.FieldID.type) {
                    self?.fetchAppointmentTypeOptions()
                }
                if fieldsToLoad.contains(AppointmentFormData.FieldID.date) {
                    self?.fetchAvailableSlots()
                }
            }
            .store(in: &self.cancellables)
    }

    private func observeFieldsChanges() {
        self.data.sink { data in
            guard let displayableValue = self.displayable.value else { return }
            let isAdvisorChanged = data.advisor !=  displayableValue.advisor
            let isTypeChanged = data.type?.title != nil && data.type?.title != displayableValue.type.title
            let isDateChanged = data.date != displayableValue.date
            self.isEnabled = (!data.notes.isEmpty && data.notes != displayableValue.notes) ||
            isAdvisorChanged ||
            isTypeChanged ||
            isDateChanged
            if self.previousData?.advisor != data.advisor {
                self.errors = self.errors.filter { $0.fieldID != AppointmentFormData.FieldID.advisor }
            }
        }.store(in: &self.cancellables)
    }

    private func fetchAdvisorOptions() {
        guard let storeID = self.displayable.value?.store.id else {
            return
        }
        self.adapter.getAvailableAdvisors(storeID: storeID,
                                          topicID: self.data.value.service?.id,
                                          slot: self.data.value.date)
        .map(ResultState.fromResult)
        .catch { error in
            return Just(.failed(ErrorDisplayable(error)))
        }
        .sink(receiveValue: { [weak self] options in
            guard let self else { return }
            self.setFieldStatus(for: AppointmentFormData.FieldID.advisor,
                                by: options.map({$0.options})) { options in
                self.data.value.getAdvisorField(allowEditAdvisor: true, options: options)
            }
            if self.data.value.advisor == nil {
                self.errors = [GenericForm.FieldError(fieldID: AppointmentFormData.FieldID.advisor, variant: .warning)]
            }
        })
        .store(in: &self.cancellables)
    }

    func fetchAppointmentTypeOptions() {
        guard let storeID = self.displayable.value?.store.id else { return }
        self.adapter.getAppointmentTypeOptions(storeID: storeID)
            .map(ResultState.fromResult)
            .catch { error in
                return Just(.failed(ErrorDisplayable(error)))
            }
            .sink(receiveValue: { [weak self] options in
                guard let self else { return }
                self.data.value[keyPath: \.type] = options.value?.defaultSelection
                self.setFieldStatus(for: AppointmentFormData.FieldID.type,
                                    by: options.map { $0.options },
                                    replaceField: self.data.value.getTypeField)
            })
            .store(in: &self.cancellables)
    }

    func fetchAvailableSlots() {
        guard let storeID = self.displayable.value?.store.id,
              let serviceID = self.data.value.service?.id else {
            return
        }
        self.adapter.getAvailableSlots(storeID: storeID,
                                       serviceID: serviceID,
                                       advisorID: self.data.value.advisor?.id)
        .map(ResultState.fromResult)
        .catch { error in
            return Just(.failed(ErrorDisplayable(error)))
        }
        .sink(receiveValue: { [weak self] options in
            guard let self else { return }
            self.data.value[keyPath: \.date] = self.data.value.date ?? self.displayable.value?.date
            self.setFieldStatus(for: AppointmentFormData.FieldID.date,
                                by: options,
                                replaceField: self.data.value.getDateField)
        })
        .store(in: &self.cancellables)
    }

    private func setFieldStatus<Options>(for fieldID: FieldID,
                                         by optionsResult: ResultState<Options, ErrorDisplayable>,
                                         replaceField: @escaping (Options) -> GenericForm.Field<AppointmentFormData>) {
        guard var newPage = self.page.value else { return }
        switch optionsResult {
        case .waiting:
            // have a disable rule if needed
            self.loadingFields.remove(fieldID)
            self.errors = self.errors.filter { $0.fieldID != fieldID }
        case .loading:
            // already have the loading field
            self.errors = self.errors.filter { $0.fieldID != fieldID }
        case .found(let options):
            self.loadingFields.remove(fieldID)
            self.errors = self.errors.filter { $0.fieldID != fieldID }
            newPage.replaceField(withID: fieldID, with: replaceField(options))
            self.page = .found(newPage)
        case .failed:
            self.loadingFields.remove(fieldID)
            self.errors = self.errors.filter { $0.fieldID != fieldID }
            self.setLoadingError(for: fieldID)
        }
    }

    func didTapClose() {
        self.onDismiss()
    }
}

// Editable form methods
extension EditAppointmentViewModel {
    // check if we assigne/ reassign a CA.
    private var canEditCA: Bool {
        return Date() < (self.displayable.value?.date.slot.startTime ?? Date()) && Grants.manager.contains(.reassignAppointment)
    }
    // check if we can edit the details.
    private var canEditDetails: Bool {
        return Date() < (self.displayable.value?.date.slot.startTime ?? Date()) && Grants.manager.contains(.canEditAppointmentDetails)
    }
    // check if we have to show the client awareness screen
    private var hasEditedAppointmentInformation: Bool {
        // check if any data has been changed except note, an action will be called according to this value.
        return (self.data.value.advisor != self.displayable.value?.advisor ||
                self.data.value.type != self.displayable.value?.type ||
                self.data.value.date != self.displayable.value?.date)
    }

    private func getFormRules() -> FieldRuleDictionary<AppointmentFormData> {
        // create array of fileds to be disabled, all fields, except "notes," are set to be disabled.
        let fieldIDsToDisable = self.page.value?.sections
            .map { $0.fields.map { $0.id }}
            .flatMap { $0 }
            .filter { $0 != AppointmentFormData.FieldID.notes } ?? []
        // Create a default disable rule for fields to be disabled
        let disableRule: GenericForm.Field<AppointmentFormData>.Rule = .disable(if: { _, _ in true })
        // Create a dictionary with field IDs mapped to the default disable rule
        var rules = Dictionary(uniqueKeysWithValues: fieldIDsToDisable.map { ($0, [disableRule]) })
        // Check if user can edit CA details
        if self.canEditCA {
            // Define rules for the AppointmentFormData.FieldID.advisor field
            let advisorRules: [GenericForm.Field<AppointmentFormData>.Rule] =  [
                // Reload the field if the current appointment has no advisor.
                .reload(fieldID: AppointmentFormData.FieldID.advisor, if: { current, previous in
                    return current.date != previous?.date
                }),
                // Enable advisor field because it was disabled at the beginning.
                .disable(if: { _, _ in false }),
                // Hide the field if the user don't have the grant permission to reassign appointments
                .hide(if: { _, _ in !Grants.manager.contains(.reassignAppointment) }) ]
            // Apply advisor rules to "advisor" field
            rules[AppointmentFormData.FieldID.advisor] = advisorRules
        }
        // Check if user can edit appointment details
        if self.canEditDetails {
            let typeRules: [GenericForm.Field<AppointmentFormData>.Rule] = [
                // Enable type field because it was disabled at the beginning.
                .disable(if: { _, _ in false }),
                // Reload the field if the advisor changes.
                .reload(fieldID: AppointmentFormData.FieldID.type, if: { current, previous in
                    return current.advisor != previous?.advisor
                })
            ]
            // Apply type rule to the "type" field
            rules[AppointmentFormData.FieldID.type] = typeRules

            let dateRules: [GenericForm.Field<AppointmentFormData>.Rule] = [
                // Enable date field because it was disabled at the beginning.
                .disable(if: { _, _ in false }),
                // Reload the field if the advisor changes.
                .reload(fieldID: AppointmentFormData.FieldID.date, if: { current, previous in
                    return current.advisor != previous?.advisor
                })
            ]
            // Apply date rule to the "date" field
            rules[AppointmentFormData.FieldID.date] = dateRules
        }
        return rules
    }

    func saveAppointment() {
        guard self.page.isSuccess, let clientID = self.displayable.value?.clientID else { return }
        self.isLoading = true
        // check the changed values and pass it only to be updated.
        self.adapter.editAppointment(newData: .init(id: self.appointmentID,
                                                    note: self.data.value.notes != self.displayable.value?.notes ? self.data.value[keyPath: \.notes] : nil,
                                                    advisorID: self.data.value.advisor != self.displayable.value?.advisor ? self.data.value[keyPath: \.advisor]?.id : nil,
                                                    type: self.data.value.type != self.displayable.value?.type ? self.data.value[keyPath: \.type] : nil,
                                                    date: self.data.value.date != self.displayable.value?.date ? self.data.value[keyPath: \.date] : nil),
                                     for: clientID)
        .sink { [weak self] completion in
            self?.isLoading = false
            if case .failure(let error) = completion {
                ToastView.show(text: error.localizedDescription, style: .error)
            }
        } receiveValue: { [weak self] _ in
            guard let self else { return }
            if self.hasEditedAppointmentInformation {
                guard let displayable = self.displayable.value else { return }
                self.onEditAppointment(displayable)
            } else {
                self.onDismiss()
            }
        }
        .store(in: &self.cancellables)
    }

}
