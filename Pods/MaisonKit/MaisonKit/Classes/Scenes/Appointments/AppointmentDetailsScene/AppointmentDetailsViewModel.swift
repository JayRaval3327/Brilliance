//  Copyright © 2023 LVMH. All rights reserved.

import Foundation
import Biodag
import Combine

final class AppointmentDetailsViewModel: BaseAppointmentFormViewModel {

    enum AttendanceLoading {
        case none
        case didAttend
        case didNotAttend
        case done
    }

    enum Labels {
        // swiftlint:disable line_length
        static let notAttendedAlertTitle = MKLocalizedString("appointment-details.appointment-not-attended.alert.title",
                                                             comment: "The title of an alert presented after a tap on the not attend button in the detail of an appointment")
        static let notAttendedAlertButtonTitle = MKLocalizedString("appointment-details.appointment-not-attended.alert.button.yes",
                                                                   comment: "The title of a destructive styled button in the alert presented after a tap on the not attended button in the detail of an appointment")
        // swiftlint:enable line_length
    }

    private let allowClient360Navigation: Bool
    @Published private(set) var attendanceLoading: AttendanceLoading = .none
    @Published private(set) var showAttendanceSelection: Bool = false
    private var timerToStartTime: Timer?

    private let router: AppointmentDetailsRouter
    private var cancellables = Set<AnyCancellable>()

    var isCancelled: Bool {
        self.displayable.value?.isCancelled ?? false
    }

    var showAttendanceBanner: Bool {
        guard let appointment = self.displayable.value else {
            return false
        }
        return appointment.date.slot.startTime < Date()
    }

    init(appointmentID: String,
         allowClient360Navigation: Bool,
         router: AppointmentDetailsRouter) {
        self.router = router
        self.allowClient360Navigation = allowClient360Navigation

        super.init(appointmentID: appointmentID,
                   isReadOnly: true,
                   router: router)
        self.onFinishCancelAppointment = self.didCancelAppointment

        self.defineInitFieldsPublisher()
        self.defineShowAttendanceSelectionPublisher()
    }

    private func defineShowAttendanceSelectionPublisher() {
        self.$displayable
            .receive(on: DispatchQueue.main)
            .sink { [weak self] _ in
                guard let self else { return }
                self.setShowAttendanceSelection()
                if !self.showAttendanceSelection, let startTime = self.displayable.value?.date.slot.startTime {
                    self.defineTimerToStartTime(startTime: startTime)
                }
            }
            .store(in: &self.cancellables)
    }

    private func defineTimerToStartTime(startTime: Date) {
        let timeIntervalSinceNow = startTime.timeIntervalSinceNow
        guard timeIntervalSinceNow > 0 else { return }
        self.timerToStartTime?.invalidate()
        self.timerToStartTime = Timer.scheduledTimer(withTimeInterval: timeIntervalSinceNow, repeats: false, block: { [weak self] _ in
            self?.setShowAttendanceSelection()
        })
    }

    private func setShowAttendanceSelection() {
        guard Features.manager.isEnabled(.appointmentAttendanceRecording, defaultValue: false),
              self.isReadOnly,
              let appointment = self.displayable.value,
              !appointment.isCancelled else {
            self.showAttendanceSelection = false
            return
        }
        self.showAttendanceSelection = appointment.attendance == .unspecified && appointment.date.slot.startTime <= Date()
    }

    func presentAppointmentAttendanceAlert() {
        let secondaryButton = AlertContext.Button(
            title: Labels.notAttendedAlertButtonTitle,
            style: .destructive(action: { [weak self] in
                self?.setAppointmentAttendance(false)
            })
        )
        self.alertContext = AlertContext(
            title: Labels.notAttendedAlertTitle,
            secondaryButton: secondaryButton
        )
    }

    func setAppointmentAttendance(_ value: Bool) {
        guard let clientID = self.displayable.value?.clientID else { return }
        self.attendanceLoading = value ? .didAttend : .didNotAttend
        self.adapter.setAppointmentAttendance(appointmentID: self.appointmentID, didAttend: value, clientID: clientID)
            .sink { [weak self] result in
                switch result {
                case .finished:
                    self?.attendanceLoading = .done
                case .failure(let error):
                    self?.attendanceLoading = .none
                    ToastView.show(text: error.localizedDescription, style: .error)
                }
            } receiveValue: { _ in }
            .store(in: &self.cancellables)
    }

    private func defineInitFieldsPublisher() {
        self.$displayable.sink { [weak self] result in
            guard let self else { return }
            self.attendanceLoading = .none
            switch result {
            case .waiting:
                self.page = .waiting
            case .loading:
                self.page = .loading(self.data.value.getPage(allowClient360Navigation: self.allowClient360Navigation, allowEditAdvisor: false))
            case .found(let displayable):
                self.data.send(AppointmentFormData(from: displayable))
                self.page = .found(self.data.value.getPage(allowClient360Navigation: self.allowClient360Navigation, allowEditAdvisor: false))
            case .failed(let error):
                self.page = .failed(error)
            }
        }
        .store(in: &self.cancellables)
    }

    private func didCancelAppointment() {
        self.timerToStartTime?.invalidate()
        if Features.manager.isEnabled(.showClientAwareness) {
            self.presentClientAwareness(for: .cancel)
        }
    }

    private func presentClientAwareness(for context: AppointmentActionOutreachContext) {
        guard let displayable = self.displayable.value else { return }
        self.router.presentClientAwareness(for: context, appointmentID: displayable.id, clientID: displayable.clientID)
    }

    private func didEditAppointment(_ previousData: AppointmentDetailsDisplayable) {
        if Features.manager.isEnabled(.showClientAwareness) {
            self.presentClientAwareness(for: .edit(previousData: previousData))
        }
    }

    func presentEditAppointment() {
        self.router.presentEditAppointment(appointmentID: self.appointmentID,
                                           onEditAppointment: self.didEditAppointment,
                                           onFinishCancelAppointment: self.didCancelAppointment)
    }
}
