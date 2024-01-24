// Copyright © 2022 LVMH. All rights reserved.

import Combine
import Biodag

/*
Book appointment fields:
 1. Store: Get store options on appear and choose the first store to be the default selection
 2. Advisor: Show only if having the grant `assignNewAppointment`.
        Disable before selecting the store. Reload when changing the store.
 3. Client: No dependency.
 4. Appointment type: Disable before selecting the store. Reload when changing the store.
 5. Appointment service:
         `assignNewAppointment` grant == false: Disable before selecting the store. Reload when changing the store.
         `assignNewAppointment` grant == true: Disable before selecting the advisor. Reload when changing the advisor.
 5. Date & Time: Disable before selecting the service. Reload when changing the service.
 6. Notes: No dependency.
 */

final class BookAppointmentViewModel: GenericForm.ViewModel<BookAppointmentFormData> {

    private let clientID: String?
    private let onDone: (BookAppointmentDoneData?) -> Void
    private var router: GenericFormRouter

    @Inject private var adapter: AppointmentsAdapter
    private var cancellables = Set<AnyCancellable>()

    @Published private var storeOptions: ResultState<FieldOptions<SelectionListItem>, ErrorDisplayable> = .waiting
    @Published private var advisorOptions: ResultState<FieldOptions<SelectedAvatar>, ErrorDisplayable> = .waiting
    @Published private var typeOptions: ResultState<FieldOptions<SelectionListItem>, ErrorDisplayable> = .waiting
    @Published private var serviceOptions: ResultState<FieldOptions<SelectionListItem>, ErrorDisplayable> = .waiting
    @Published private var availableSlots: ResultState<[Date: CalendarSlotsDisplayable], ErrorDisplayable> = .waiting

    init(clientID: String? = nil,
         onDone: @escaping (BookAppointmentDoneData?) -> Void,
         router: GenericFormRouter) {

        self.clientID = clientID
        self.onDone = onDone
        self.router = router

        let data = BookAppointmentFormData()

        super.init(page: data.getPage(),
                   data: CurrentValueSubject(data),
                   rules: data.getRules(allowClientSelection: clientID == nil,
                                        allowAdvisorSelection: Grants.manager.contains(.assignNewAppointment)),
                   router: router)

        self.observeData()
        self.observeFieldsToReload()
        self.observeStoreOptionsPublisher()
        self.observeTypeOptionsPublisher()
        self.observeServiceOptionsPublisher()
        self.observeAvailableSlotsPublisher()
        self.observeAdvisorsPublisher()
    }

    func didTapClose() {
        self.onDone(nil)
    }

    func onAppear() {
        self.loadingFields = [BookAppointmentFormData.FieldID.store]
    }

    private func observeData() {
        self.data.sink { [weak self] newData in
            guard let self, self.previousData != nil else { return }
            if self.previousData?.store != newData.store {
                self.errors = self.errors.filter { $0.fieldID != BookAppointmentFormData.FieldID.type }
                self.errors = self.errors.filter { $0.fieldID != BookAppointmentFormData.FieldID.service }
                self.errors = self.errors.filter { $0.fieldID != BookAppointmentFormData.FieldID.advisor }
            }
            if self.previousData?.advisor != newData.advisor {
                self.errors = self.errors.filter { $0.fieldID != BookAppointmentFormData.FieldID.service }
            }
            if self.previousData?.service != newData.service {
                self.errors = self.errors.filter { $0.fieldID != BookAppointmentFormData.FieldID.date }
            }
        }
        .store(in: &self.cancellables)
    }

    private func observeFieldsToReload() {
        self.$loadingFields
            .receive(on: DispatchQueue.main)
            .filter { !$0.isEmpty }
            .sink { [weak self] fieldsToLoad in
                if fieldsToLoad.contains(BookAppointmentFormData.FieldID.store) {
                    self?.fetchAppointmentStoreOptions()
                }
                if fieldsToLoad.contains(BookAppointmentFormData.FieldID.type) {
                    self?.fetchAppointmentTypeOptions()
                }
                if fieldsToLoad.contains(BookAppointmentFormData.FieldID.service) {
                    self?.fetchServiceOptions()
                }
                if fieldsToLoad.contains(BookAppointmentFormData.FieldID.date) {
                    self?.fetchAvailableSlots()
                }
                if fieldsToLoad.contains(BookAppointmentFormData.FieldID.advisor) {
                    self?.fetchAdvisorOptions()
                }
            }
            .store(in: &self.cancellables)
    }

    private func setFieldStatus<Options>(for fieldID: FieldID,
                                         by optionsResult: ResultState<Options, ErrorDisplayable>,
                                         replaceField: @escaping (Options) -> GenericForm.Field<BookAppointmentFormData>) {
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

    func createAppointment() {
        guard let appointment = self.data.value.getDisplayable(clientID: self.clientID) else {
            return
        }
        self.isLoading = true
        self.adapter.createAppointment(data: appointment)
            .sink { [weak self] completion in
                self?.isLoading = false
                if case .failure(let error) = completion {
                    ToastView.show(text: error.localizedDescription, style: .error)
                }
            } receiveValue: { [weak self] appointmentID in
                self?.onDone(BookAppointmentDoneData(appointmentID: appointmentID, clientID: appointment.clientID))
            }
            .store(in: &self.cancellables)
    }
}

// Observe options methods
private extension BookAppointmentViewModel {

    func observeStoreOptionsPublisher() {
        self.$storeOptions.sink { [weak self] options in
            guard let self else { return }
            self.data.value[keyPath: \.store] = options.value?.defaultSelection
            self.setFieldStatus(for: BookAppointmentFormData.FieldID.store,
                                by: options.map { $0.options },
                                replaceField: self.data.value.getStoreField)
        }
        .store(in: &self.cancellables)
    }

    func observeTypeOptionsPublisher() {
        self.$typeOptions.sink { [weak self] options in
            guard let self else { return }
            self.data.value[keyPath: \.type] = options.value?.defaultSelection
            self.setFieldStatus(for: BookAppointmentFormData.FieldID.type,
                                by: options.map { $0.options },
                                replaceField: self.data.value.getTypeField)
        }
        .store(in: &self.cancellables)
    }

    func observeServiceOptionsPublisher() {
        self.$serviceOptions.sink { [weak self] options in
            guard let self else { return }
            self.data.value[keyPath: \.service] = options.value?.defaultSelection
            self.setFieldStatus(for: BookAppointmentFormData.FieldID.service,
                                by: options.map { $0.options },
                                replaceField: self.data.value.getServiceField)
        }
        .store(in: &self.cancellables)
    }

    func observeAvailableSlotsPublisher() {
        self.$availableSlots.sink { [weak self] options in
            guard let self else { return }
            self.setFieldStatus(for: BookAppointmentFormData.FieldID.date,
                                by: options,
                                replaceField: self.data.value.getDateField)
        }
        .store(in: &self.cancellables)
    }

    func observeAdvisorsPublisher() {
        self.$advisorOptions.sink { [weak self] options in
            guard let self else { return }
            if let defaultSelection = options.value?.defaultSelection {
                self.data.value[keyPath: \.advisor] = defaultSelection
            }
            self.setFieldStatus(for: BookAppointmentFormData.FieldID.advisor,
                                by: options.map { $0.options },
                                replaceField: self.data.value.getAdvisorField)
        }
        .store(in: &self.cancellables)
    }
}

// Fetch methods
private extension BookAppointmentViewModel {

    func fetchAppointmentStoreOptions() {
        self.storeOptions = .loading(nil)
        self.adapter.getAppointmentStoreOptions()
            .tryMap { items in
                if items.value?.options.isEmpty == true {
                    throw EmptyDataError()
                }
                return items
            }
            .map(ResultState.fromResult)
            .catch { error in
                return Just(.failed(ErrorDisplayable(error)))
            }
            .assign(to: &self.$storeOptions)
    }

    func fetchAppointmentTypeOptions() {
        guard let storeID = self.data.value.store?.id else { return }
        self.typeOptions = .loading(nil)
        self.adapter.getAppointmentTypeOptions(storeID: storeID)
            .tryMap { items in
                if items.value?.options.isEmpty == true {
                    throw EmptyDataError()
                }
                return items
            }
            .map(ResultState.fromResult)
            .catch { error in
                return Just(.failed(ErrorDisplayable(error)))
            }
            .assign(to: &self.$typeOptions)
    }

    func fetchServiceOptions() {
        guard let storeID = self.data.value.store?.id else { return }
        self.serviceOptions = .loading(nil)
        self.adapter.getAppointmentServiceOptions(storeID: storeID,
                                                  advisorID: self.data.value.advisor?.id)
            .tryMap { items in
                if items.value?.options.isEmpty == true {
                    throw EmptyDataError()
                }
                return items
            }
            .map(ResultState.fromResult)
            .catch { error in
                return Just(.failed(ErrorDisplayable(error)))
            }
            .assign(to: &self.$serviceOptions)
    }

    func fetchAvailableSlots() {
        guard let storeID = self.data.value.store?.id,
              let serviceID = self.data.value.service?.id else {
            self.availableSlots = .waiting
            return
        }
        self.availableSlots = .loading(nil)
        self.adapter.getAvailableSlots(storeID: storeID,
                                       serviceID: serviceID,
                                       advisorID: self.data.value.advisor?.id,
                                       appointmentID: nil)
            .tryMap { items in
                if items.value?.values.compactMap({ $0 }).isEmpty == true {
                    throw EmptyDataError()
                }
                return items
            }
            .map(ResultState.fromResult)
            .catch { error in
                return Just(.failed(ErrorDisplayable(error)))
            }
            .assign(to: &self.$availableSlots)
    }

    func fetchAdvisorOptions() {
        guard let storeID = self.data.value.store?.id else {
            self.advisorOptions = .waiting
            return
        }
        self.advisorOptions = .loading(nil)
        self.adapter.getAvailableAdvisors(storeID: storeID,
                                          topicID: self.data.value.service?.id,
                                          slot: self.data.value.date,
                                          appointmentID: nil)
            .tryMap { items in
                if items.value?.options.isEmpty == true {
                    throw EmptyDataError()
                }
                return items
            }
            .map(ResultState.fromResult)
            .catch { error in
                return Just(.failed(ErrorDisplayable(error)))
            }
            .assign(to: &self.$advisorOptions)
    }
}

private extension BookAppointmentFormData {
    func getDisplayable(clientID: String?) -> BookAppointmentDisplayable? {
        guard let clientID = clientID ?? self.client?.id,
              let store = self.store,
              let type = self.type,
              let service = self.service,
              let date = self.date else {
            return nil
        }
        return BookAppointmentDisplayable(clientID: clientID,
                                          store: store,
                                          advisorID: self.advisor?.id,
                                          type: type,
                                          service: service,
                                          date: date,
                                          notes: self.notes)
    }
}

private struct EmptyDataError: Error { }
