// Copyright © 2022 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI
import MaisonKitUI

struct AppointmentDetailsFormView: View {

    private enum Labels {
        static let appointmentCencelled = MKLocalizedString("appointment-details.appointment-cancelled.description",
                                                            comment: "The banner description showing after the appointment has been cancelled")
        static let cancelAppointmentButtonLabel = MKLocalizedString("appointment-details.appointment-cancelled.button.label",
                                                                    comment: "The title of a red button in the detail of an appointment that cancel the appointment when tapped")
    }

    @ObservedObject private var viewModel: AppointmentDetailsFormViewModel

    init(viewModel: AppointmentDetailsFormViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        VStack {
            GenericForm.FormView(viewModel: self.viewModel)
                .disabled(self.viewModel.isCancelled)

            self.buildCancelButton()
        }
        .withNoticeText(text: self.viewModel.isCancelled ? Labels.appointmentCencelled : nil,
                        variant: "alert")
        .alert(alertContext: self.$viewModel.alertContext)
    }

    @ViewBuilder
    private func buildCancelButton() -> some View {
        if self.viewModel.displayable.isSuccess && self.viewModel.isCancellable {
            Button(title: Labels.cancelAppointmentButtonLabel,
                   isLoading: self.viewModel.isCancelling,
                   expandHorizontally: true,
                   action: self.viewModel.didTapCancelButton)
            .buttonStyle(.alert)
            .padding(.horizontal)
            .padding(.vertical)
        }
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
            isCancelled: false)
    }
}
