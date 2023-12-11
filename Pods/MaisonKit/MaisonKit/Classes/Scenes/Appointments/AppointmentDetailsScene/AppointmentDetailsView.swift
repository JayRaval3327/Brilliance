//  Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI
import MaisonKitUI

struct AppointmentDetailsView: View {

    private enum Labels {
        static let appointmentCancelled = MKLocalizedString("appointment-details.appointment-cancelled.description",
                                                            comment: "The banner description showing after the appointment has been cancelled")
        static let didAttendAppointmentButtonLabel = MKLocalizedString("appointment-details.appointment-attended.button.label",
                                                                       comment: "The title of a button in the detail of an appointment that set the appointment as attended")
        static let didNotAttendAppointmentButtonLabel = MKLocalizedString("appointment-details.appointment-not-attended.button.label",
                                                                          comment: "The title of a button in the detail of an appointment that set the appointment as not attended")
        static let attendanceInfoTextLabel = MKLocalizedString("appointment-details.attendance.description.label",
                                                               comment: "Text to show under the attendance button in appointment details")
    }

    @ObservedObject private var viewModel: AppointmentDetailsViewModel

    init(viewModel: AppointmentDetailsViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        GenericForm.FormView(viewModel: self.viewModel)
            .accessibilityIdentifier("details_container")
            .withNoticeText(text: self.viewModel.isCancelled ? Labels.appointmentCancelled : nil,
                            variant: "alert")
            .withNoticeText(text: self.viewModel.showAttendanceBanner ? self.viewModel.displayable.value?.attendanceText : nil,
                            variant: self.viewModel.displayable.value?.attendanceAlertVariant)
            .alert(alertContext: self.$viewModel.alertContext)
            .withFloatingActionView(fabContent: self.buildBottomButton)
    }

    @ViewBuilder
    private func buildBottomButton() -> some View {
        if self.viewModel.displayable.isSuccess && self.viewModel.isCancellable {
            self.buildCancelButton()
        } else if self.viewModel.showAttendanceSelection {
            self.buildAttendanceView()
        }
    }

    @ViewBuilder
    private func buildAttendanceView() -> some View {
        VStack {
            self.buildAttendanceButtons()
            Info(infoValue: Labels.attendanceInfoTextLabel)
        }
    }

    @ViewBuilder
    private func buildAttendanceButtons() -> some View {
        HStack {
            Button(title: Labels.didNotAttendAppointmentButtonLabel,
                   isLoading: self.viewModel.attendanceLoading == .didNotAttend,
                   expandHorizontally: true,
                   action: self.viewModel.presentAppointmentAttendanceAlert)
            .buttonStyle(.secondary)
            .disabled(self.viewModel.attendanceLoading == .didAttend || self.viewModel.attendanceLoading == .done)

            Button(title: Labels.didAttendAppointmentButtonLabel,
                   isLoading: self.viewModel.attendanceLoading == .didAttend,
                   expandHorizontally: true,
                   action: {
                self.viewModel.setAppointmentAttendance(true)
            })
            .buttonStyle(.primary)
            .disabled(self.viewModel.attendanceLoading == .didNotAttend || self.viewModel.attendanceLoading == .done)
        }
        .padding(.horizontal)
    }

    @ViewBuilder
    private func buildCancelButton() -> some View {
        AppointmentCancelButton(isCancelling: self.viewModel.isCancelling,
                                didTap: self.viewModel.didTapCancelButton)
    }
}

private extension AppointmentDetailsDisplayable {

    enum Labels {
        static let didNotAttendBannerText = MKLocalizedString("appointment-details.appointment-not-attended.description",
                                                              comment: "The description in the banner if the client has not attended the appointment")
        static let didAttendBannerText = MKLocalizedString("appointment-details.appointment.attended.description",
                                                           comment: "The description in the banner if the client has attended the appointment")
    }

    var attendanceText: String? {
        switch self.attendance {
        case .didAttend:
            return Labels.didAttendBannerText
        case .didNotAttend:
            return Labels.didNotAttendBannerText
        default:
            return nil
        }
    }

    var attendanceAlertVariant: String? {
        switch self.attendance {
        case .didAttend:
            return "success"
        case .didNotAttend:
            return "alert"
        default:
            return nil
        }
    }
}
