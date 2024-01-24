//  Copyright © 2023 LVMH. All rights reserved.

import Foundation
import Biodag
import Combine

final class EditAppointmentViewModel: BaseAppointmentFormViewModel {
    enum Labels {
        // swiftlint:disable line_length
        static let errorMessage = MKLocalizedString("appointment-details.appointment-edit.ca-select.message",
                                                    comment: "The meassge in the CA field to tell the user in case of unassigned appointment, that he should select an advisor to be able to update the appointment ")
        // swiftlint:enable line_length
    }
    private let onDismiss: () -> Void
    @Published private(set) var isSavingEnabled: Bool = false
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
                if self.canEditDetails {
                    self.loadingFields.insert(AppointmentFormData.FieldID.type)
                }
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
            let updatedData = AppointmentUpdateData(newData: data, previousData: displayableValue)
            self.isSavingEnabled = updatedData.isValid
            // Remove the error from the CA field after setting the advisor for an unssigned appointment.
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
                                          slot: self.data.value.date,
                                          appointmentID: self.appointmentID)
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
                self.errors = [GenericForm.FieldError(fieldID: AppointmentFormData.FieldID.advisor,
                                                      variant: .error,
                                                      message: self.canEditDetails ? Labels.errorMessage : nil)]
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
                self.data.value[keyPath: \.type] = self.data.value.type ?? self.displayable.value?.type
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
                                       advisorID: self.data.value.advisor?.id,
                                       appointmentID: self.appointmentID)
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
        return self.data.value.isEditable && Grants.manager.contains(.reassignAppointment)
    }
    // check if we can edit the details including assigning and reassigning a CA.
    private var canEditDetails: Bool {
        return self.data.value.isEditable && Grants.manager.contains(.canEditAppointmentDetails)
    }

    private func getFormRules() -> FieldRuleDictionary<AppointmentFormData> {
        // Rules will be added to these fields based on grants.
        let grantsBasedFields = [AppointmentFormData.FieldID.notes,
                                 AppointmentFormData.FieldID.advisor,
                                 AppointmentFormData.FieldID.type,
                                 AppointmentFormData.FieldID.date]
        let fieldIDsToDisable = self.page.value?.sections
            .map { $0.fields.map { $0.id }}
            .flatMap { $0 }
            .filter { !grantsBasedFields.contains($0)} ?? []
        let disableRule: GenericForm.Field<AppointmentFormData>.Rule = .disable(if: { _, _ in true })
        // Create a dictionary with field IDs mapped to the default disable rule
        var rules = Dictionary(uniqueKeysWithValues: fieldIDsToDisable.map { ($0, [disableRule]) })

        let advisorRules: [GenericForm.Field<AppointmentFormData>.Rule] =  [
            // Reload the field if the current appointment slot has changed and you have the grants to edit this field.
            .reload(fieldID: AppointmentFormData.FieldID.advisor, if: { current, previous in
                return current.date != previous?.date && (self.canEditCA || self.canEditDetails)
            }),
            .hide(if: { _, _ in !self.canEditCA && !self.canEditDetails })
        ]
        rules[AppointmentFormData.FieldID.advisor] = advisorRules

        let typeRules: [GenericForm.Field<AppointmentFormData>.Rule] = [
            .disable(if: {current, _ in
                current.advisor == nil || !self.canEditDetails
            })
        ]
        rules[AppointmentFormData.FieldID.type] = typeRules

        let dateRules: [GenericForm.Field<AppointmentFormData>.Rule] = [
            // Reload the field if the advisor changes and user have the grant.
            .reload(fieldID: AppointmentFormData.FieldID.date, if: { current, previous in
                return current.advisor != previous?.advisor && self.canEditDetails
            }),
            .disable(if: {current, _ in
                current.advisor == nil || !self.canEditDetails
            })
        ]
        rules[AppointmentFormData.FieldID.date] = dateRules

        return rules
    }

    func saveAppointment() {
        guard let displayable = self.displayable.value else {return }
        guard self.page.isSuccess else { return }
        self.isLoading = true
        let updatedData = AppointmentUpdateData(newData: self.data.value, previousData: displayable)
        self.adapter.editAppointment(newData: updatedData, for: displayable.clientID)
            .sink { [weak self] completion in
                self?.isLoading = false
                if case .failure(let error) = completion {
                    ToastView.show(text: error.localizedDescription, style: .error)
                }
            } receiveValue: { [weak self] _ in
                guard let self else { return }
                if updatedData.hasUpdatedImportantData {
                    self.onEditAppointment(displayable)
                } else {
                    self.onDismiss()
                }
            }
            .store(in: &self.cancellables)
    }
}

extension AppointmentUpdateData {
    init(newData: AppointmentFormData, previousData: AppointmentDetailsDisplayable) {
        self = .init(id: previousData.id,
                     note: newData.notes != (previousData.notes ?? "") ? newData[keyPath: \.notes] : nil,
                     advisorID: newData.advisor != previousData.advisor ? newData[keyPath: \.advisor]?.id : nil,
                     type: newData.type != previousData.type ? newData[keyPath: \.type] : nil,
                     date: newData.date != previousData.date ? newData[keyPath: \.date] : nil)
    }

    var hasUpdatedImportantData: Bool {
        // check if any data has been changed except note, an action will be called according to this value.
        // usally used to send client awaraness.
        return self.advisorID != nil || self.type != nil || self.date != nil
    }

    var isValid: Bool {
        return self.hasUpdatedImportantData || self.note != nil
    }
}
