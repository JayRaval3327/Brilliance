// Copyright © 2022 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI
import MaisonKitUI

struct AppointmentDetailsFormView: View {

    private enum Labels {
        static let appointmentCancelled = MKLocalizedString("appointment-details.appointment-cancelled.description",
                                                            comment: "The banner description showing after the appointment has been cancelled")
        static let cancelAppointmentButtonLabel = MKLocalizedString("appointment-details.appointment-cancelled.button.label",
                                                                    comment: "The title of a red button in the detail of an appointment that cancel the appointment when tapped")
        static let didAttendAppointmentButtonLabel = MKLocalizedString("appointment-details.appointment-attended.button.label",
                                                                       comment: "The title of a button in the detail of an appointment that set the appointment as attended")
        static let didNotAttendAppointmentButtonLabel = MKLocalizedString("appointment-details.appointment-not-attended.button.label",
                                                                          comment: "The title of a button in the detail of an appointment that set the appointment as not attended")
        static let attendanceInfoTextLabel = MKLocalizedString("appointment-details.attendance.description.label",
                                                               comment: "Text to show under the attendance button in appointment details")
    }

    private enum AccessibilityIdentifiers {
        static let cancelButton = "cancel_appointment"
    }

    @ObservedObject private var viewModel: AppointmentDetailsFormViewModel

    init(viewModel: AppointmentDetailsFormViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        GenericForm.FormView(viewModel: self.viewModel)
            .accessibilityIdentifier("details_container")
            .disabled(self.viewModel.isCancelled)
            .withNoticeText(text: self.viewModel.isCancelled ? Labels.appointmentCancelled : nil,
                            variant: "alert")
            .withNoticeText(text: self.viewModel.attendanceText,
                            variant: self.viewModel.attendanceAlertVariant)
            .alert(alertContext: self.$viewModel.alertContext)
            .withFloatingActionView(fabContent: self.buildBottomButton)
    }

    @ViewBuilder
    private func buildBottomButton() -> some View {
        if self.viewModel.displayable.isSuccess && self.viewModel.isCancellable {
            self.buildCancelButton()
        } else if self.viewModel.shouldShowAttendanceSelection {
            self.buildAttendanceView()
        }
    }

    @ViewBuilder
    private func buildAttendanceView() -> some View {
        VStack {
            self.buildAttendanceButtons()
            Info(value: Labels.attendanceInfoTextLabel, alignment: nil)
        }
    }

    @ViewBuilder
    private func buildAttendanceButtons() -> some View {
        HStack {
            Button(title: Labels.didNotAttendAppointmentButtonLabel,
                   isLoading: self.viewModel.isLoading,
                   expandHorizontally: true) {
                self.viewModel.setAppointmentAttendance(true)
            }.buttonStyle(.secondary)
            Button(title: Labels.didAttendAppointmentButtonLabel,
                   isLoading: self.viewModel.isLoading,
                   expandHorizontally: true,
                   action: self.viewModel.presentAppointmentAttendanceAlert)
            .buttonStyle(.primary)
        }
        .padding(.horizontal)
    }

    @ViewBuilder
    private func buildCancelButton() -> some View {
        Button(title: Labels.cancelAppointmentButtonLabel,
               isLoading: self.viewModel.isCancelling,
               expandHorizontally: true,
               action: self.viewModel.didTapCancelButton)
        .buttonStyle(.alert)
        .accessibilityIdentifier(AccessibilityIdentifiers.cancelButton)
        .padding()
    }
}

private extension AppointmentDetailsDisplayable {
    static var loadingDisplayable: AppointmentDetailsDisplayable {
        AppointmentDetailsDisplayable(
            id: UUID().uuidString,
            clientID: UUID().uuidString,
            clientName: "Sarah Materazzo",
            advisor: SelectedAvatar(id: UUID().uuidString, name: "Steven Smith", imageURL: nil),
            store: SelectionListItem(id: UUID().uuidString, title: "The appointment store"),
            type: SelectionListItem(id: UUID().uuidString, title: "The appointment type"),
            service: SelectionListItem(id: UUID().uuidString, title: "The service"),
            date: DateAndSlot(date: Date(), slot: CalendarSlot(id: UUID().uuidString, startTime: Date(), endTime: Date())),
            notes: "The client is interested into the newesst collection, wants to buy a present for a relative.",
            isEditable: true,
            isCancellable: false,
            isCancelled: false,
            attendance: .notStarted)
    }
}
