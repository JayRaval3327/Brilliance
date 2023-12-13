// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import Combine
import Biodag

class BaseAppointmentFormViewModel: GenericForm.ViewModel<AppointmentFormData> {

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

    let appointmentID: String
    var onFinishCancelAppointment: (() -> Void)?

    @Published var displayable: ResultState<AppointmentDetailsDisplayable, ErrorDisplayable> = .waiting
    @Published private(set) var isCancelling: Bool = false
    @Published private(set) var isCancellable: Bool = false
    private var timerToStartTime: Timer?

    @Inject var adapter: AppointmentsAdapter
    @Published var alertContext: AlertContext?
    private var cancellables = Set<AnyCancellable>()

    init(appointmentID: String,
         isReadOnly: Bool,
         router: GenericFormRouter) {
        self.appointmentID = appointmentID

        super.init(data: CurrentValueSubject(AppointmentFormData(from: AppointmentDetailsDisplayable.loading)),
                   isReadOnly: isReadOnly,
                   router: router)

        self.defineIsCancellablePublisher()
    }

    func fetchAppointment() {
        self.adapter.getAppointmentDetails(appointmentID: self.appointmentID)
            .handleEvents(receiveSubscription: { [weak self] _ in
                self?.displayable = .loading(nil)
            })
            .map(ResultState.fromResult)
            .catch { return Just(.failed(ErrorDisplayable($0))) }
            .assign(to: &self.$displayable)
    }

    private func defineIsCancellablePublisher() {
        self.$displayable
            .receive(on: DispatchQueue.main)
            .sink { [weak self] _ in
                guard let self else { return }
                self.setIsCancellable()
                if self.isCancellable, let startTime = self.displayable.value?.date.slot.startTime {
                    self.defineTimerToStartTime(startTime: startTime)
                }
            }
            .store(in: &self.cancellables)
    }

    private func defineTimerToStartTime(startTime: Date) {
        self.timerToStartTime?.invalidate()
        let timeIntervalSinceNow = startTime.timeIntervalSinceNow
        self.timerToStartTime = Timer.scheduledTimer(withTimeInterval: timeIntervalSinceNow, repeats: false, block: { [weak self] _ in
            self?.setIsCancellable()
        })
    }

    private func setIsCancellable() {
        guard let appointment = self.displayable.value else {
            self.isCancellable = false
            return
        }
        self.isCancellable = !appointment.isCancelled && appointment.isCancellable && appointment.date.slot.startTime > Date()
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
                    self?.timerToStartTime?.invalidate()
                    self?.onFinishCancelAppointment?()
                case .failure(let error):
                    ToastView.show(text: error.localizedDescription, style: .error)
                }
            } receiveValue: { _ in }
            .store(in: &self.cancellables)
    }
    
//    func setTimerOfAttendance() {
//        let timeInterval = Date().timeIntervalSince(self.displayable.value?.date.date ?? .distantFuture)
////        let timer = Timer.scheduledTimer(withTimeInterval: timeInterval, repeats: false) { _ in
////            self.attendance
////        }
//        guard let date = self.displayable.value?.date.date else { return }
//        let timer = Timer(fire: date, interval: 0, repeats: false) { _ in
//            print("Hi")
//        }
////        Timer(fireAt: date, interval: timeInterval, target: nil, selector: nil, userInfo: nuk, repeats: <#T##Bool#>)
//    }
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
                                      notes: nil,
                                      isEditable: false,
                                      isCancellable: false,
                                      attendance: .unspecified)
    }
}
