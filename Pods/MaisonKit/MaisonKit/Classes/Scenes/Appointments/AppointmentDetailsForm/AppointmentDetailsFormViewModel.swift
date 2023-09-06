// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import Biodag
import Combine

final class AppointmentDetailsFormViewModel: GenericForm.ViewModel<AppointmentDetailsFormData> {

    enum Labels {
        // swiftlint:disable line_length
        static let cancelAppointmentAlertTitle = MKLocalizedString("appointment-details.appointment-cancelled.alert.title",
                   comment: "The title of an alert presented after a tap on the cancel button in the detail of an appointment that ask the user about it's intention of canceling the appointment or not")

        static let cancelAppointmentAlertButtonYes = MKLocalizedString("appointment-details.appointment-cancelled.alert.button.yes",
                   comment: "The title of a destructive styled button in the alert presented after a tap on the cancel button in the detail of an appointment that will cancel the appointment when tapped")

        static let cancelAppointmentAlertButtonNo = MKLocalizedString("appointment-details.appointment-cancelled.alert.button.no",
                   comment: "The title of a normally styled button in the alert presented after a tap on the cancel button in the detail of an appointment that will dismiss the alert and do no change to the appointment when tapped")
        // swiftlint:enable line_length
    }

    private let appointmentID: String
    let mode: AppointmentDetailsFormMode

    @Published private(set) var displayable: ResultState<AppointmentDetailsDisplayable, ErrorDisplayable> = .waiting
    @Published private(set) var isCancelling: Bool = false

    private let router: AppointmentDetailsFormRouter
    @Inject private var adapter: AppointmentsAdapter
    @Published var alertContext: AlertContext?
    private var cancellables = Set<AnyCancellable>()

    var isCancelled: Bool {
        self.displayable.value?.isCancelled ?? false
    }

    var isCancellable: Bool {
        !self.isCancelled && (self.displayable.value?.isCancellable ?? false)
    }

    init(appointmentID: String,
         mode: AppointmentDetailsFormMode,
         router: AppointmentDetailsFormRouter) {
        self.appointmentID = appointmentID
        self.router = router
        self.mode = mode

        super.init(data: CurrentValueSubject(AppointmentDetailsFormData(from: AppointmentDetailsDisplayable.loading)),
                   isReadOnly: mode.isReadOnly,
                   router: router)

        self.defineInitFieldsPublisher()
    }

    func fetchAppointment() {
        self.adapter.getAppointmentDetails(appointmentID: self.appointmentID)
            .handleEvents(receiveSubscription: { [weak self] _ in
                guard let self = self else { return }
                self.displayable = .loading(nil)
            })
            .catch { return Just(.failure(ErrorDisplayable($0))) }
            .sink(receiveValue: { [weak self] result in
                guard let self = self else { return }
                switch result {
                case .failure(let error):
                    self.displayable = .failed(error)
                case .success(let displayable):
                    self.displayable = .found(displayable)
                }
            })
            .store(in: &self.cancellables)
    }

    private func defineInitFieldsPublisher() {
        self.$displayable.sink { result in
            switch result {
            case .waiting:
                self.page = .waiting
            case .loading:
                self.page = .loading(self.data.value.getPage(shouldAllowClient360Navigation: self.mode.shouldAllowClient360Navigation))
            case .found(let displayable):
                self.data.send(AppointmentDetailsFormData(from: displayable))
                self.page = .found(self.data.value.getPage(shouldAllowClient360Navigation: self.mode.shouldAllowClient360Navigation))
                self.rules = self.getFormRules()
            case .failed(let error):
                self.page = .failed(error)
            }
        }
        .store(in: &self.cancellables)
    }

    func didTapCancelButton() {
        self.alertContext = AlertContext(
            title: Labels.cancelAppointmentAlertTitle,
            primaryButton: AlertContext.Button(title: Labels.cancelAppointmentAlertButtonNo,
                                               style: .default(action: { })),
            secondaryButton: AlertContext.Button(title: Labels.cancelAppointmentAlertButtonYes,
                                                 style: .destructive(action: self.cancelAppointment)))
    }

    private func cancelAppointment() {
        self.isCancelling = true
        self.adapter.cancelAppointment(appointmentID: self.appointmentID)
            .sink { [weak self] result in
                self?.isCancelling = false
                switch result {
                case .finished:
                    self?.onFinishCancelAppointment()
                case .failure(let error):
                    ToastView.show(text: error.localizedDescription, style: .error)
                }
            } receiveValue: { _ in }
            .store(in: &self.cancellables)
    }

    private func onFinishCancelAppointment() {
        switch self.mode {
        case .read:
            self.presentClientAwarenessForCancellation()
        case .edit(let didCancel, _):
            didCancel()
        }
    }

    private func presentClientAwarenessForCancellation() {
        guard let displayable = self.displayable.value else { return }
        self.router.presentClientAwarenessForCancellation(appointmentID: displayable.id, clientID: displayable.clientID)
    }

    func presentEditAppointment() {
        self.router.presentEditAppointment(appointmentID: self.appointmentID,
                                           didCancel: self.presentClientAwarenessForCancellation)
    }
}

// Editable form methods
extension AppointmentDetailsFormViewModel {

    private func getFormRules() -> FieldRuleDictionary<AppointmentDetailsFormData> {

        // All fields should be disabled in edit mode except of the "notes" field
        let fieldIDsToDisable = self.page.value?.sections.map { $0.fields.map { $0.id }}.flatMap { $0 }.filter { $0 != "notes" } ?? []
        let disableRule: GenericForm.Field<AppointmentDetailsFormData>.Rule = .disable(if: { _, _ in !self.mode.isReadOnly })
        var rules = Dictionary(uniqueKeysWithValues: fieldIDsToDisable.map { ($0, [disableRule]) })

        let hideAdvisorRule: GenericForm.Field<AppointmentDetailsFormData>.Rule = .hide(if: { _, _ in
            return !Grants.manager.contains(.reassignAppointment)
        })
        rules["advisor"]?.append(hideAdvisorRule)

        return rules
    }

    func saveAppointment() {
        guard self.page.isSuccess else { return }
        self.isLoading = true
        self.adapter.editAppointment(appointmentID: self.appointmentID, notes: self.data.value[keyPath: \.notes])
            .sink { [weak self] completion in
                self?.isLoading = false
                if case .failure(let error) = completion {
                    ToastView.show(text: error.localizedDescription, style: .error)
                }
            } receiveValue: { [weak self] _ in
                self?.mode.onDismiss?()
            }
            .store(in: &self.cancellables)
    }

    func didTapClose() {
        self.mode.onDismiss?()
    }
}

private extension AppointmentDetailsDisplayable {
    static var loading: AppointmentDetailsDisplayable {
        AppointmentDetailsDisplayable(id: UUID().uuidString,
                                      clientID: "clientID",
                                      clientName: "clientName",
                                      advisor: SelectedAvatar(id: UUID().uuidString, name: "advisorName", imageURL: nil),
                                      store: .init(id: UUID().uuidString, title: "title"),
                                      type: .init(id: UUID().uuidString, title: "title"),
                                      service: .init(id: UUID().uuidString, title: "title"),
                                      date: .init(date: Date(), slot: .init(startTime: Date(), endTime: Date())),
                                      notes: "notes",
                                      isEditable: false,
                                      isCancellable: false)
    }
}
