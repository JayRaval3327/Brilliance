//  Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import MaisonKitUI
import StylableSwiftUI

struct AppointmentsContainerView: View {

    private enum Labels {
        static let unassignedCount = MKLocalizedString("appointments-container.unassigned.toolbar.appointments-count.title",
                                                       comment: "The toolbar title for showing the unassigned appointments count in the main appointments screen")
        static let viewAllTitle = MKLocalizedString("appointments-container.unassigned.toolbar.view-all-button",
                                                    comment: "The text to show for the view all unassined appointments button in the main appointments screen")
    }

    @ObservedObject private var viewModel: AppointmentsContainerViewModel

    init(viewModel: AppointmentsContainerViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        ResultStateViewBuilder(result: self.viewModel.displayable)
            .setLoadingView {
                self.buildMain(displayable: AppointmentsContainerDisplayable.loading)
            }
            .buildContent(self.buildMain)
    }

    private func buildMain(displayable: AppointmentsContainerDisplayable) -> some View {
        MKList {
            self.buildUnassignedToolbar(itemsCount: displayable.unassignedAppointments.count)
            self.buildUnassinedList(appointments: displayable.unassignedAppointments)
            self.buildAppointmentsToolbar()
            self.buildAppointmentsList()
        }
        .refreshable {
            await self.viewModel.refreshAppointments()
        }
    }

    private func buildUnassignedToolbar(itemsCount: Int) -> some View {
        SearchToolbarView(title: String(format: Labels.unassignedCount, itemsCount)) {
            StyledButton(buttonData: ButtonData(label: Labels.viewAllTitle,
                                                action: self.viewModel.presentUnassignedAppointments),
                         style: "button-toolbar",
                         iconSize: .medium)
        }
    }

    private func buildUnassinedList(appointments: [UnassignedAppointmentItem]) -> some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack {
                ForEach(appointments) { appointment in
                    Button {
                        self.viewModel.presentAppointmentDetails(appointment.id)
                    } label: {
                        // TODO: Replace with `ActionBlock`
                        StylableGroup("block/action") {
                            VStack(alignment: .leading) {
                                Text(appointment.date.getUnassignedDateString())
                                    .style("title")
                                Text(appointment.clientName)
                                    .style("subtitle")
                                Spacer()
                                Text(appointment.date.getUnassignedTimeString())
                                    .style("body")
                            }
                            .frame(width: 95, height: 80).background(.gray)
                        }
                    }

                }
            }
            .padding(.horizontal, 14)
        }
        .padding(.bottom, 14)
    }

    private func buildAppointmentsToolbar() -> some View {
        // TODO: Implement correctly in the relevant ticket
        SearchToolbarView(title: "All appointment") {
            StyledButton(buttonData: ButtonData(label: "Filter",
                                                icon: "icon-filter",
                                                action: self.viewModel.presentAssignedAppointments),
                         style: "button-toolbar",
                         iconSize: .medium)
        }
        .addStyledRowDivider()
    }

    private func buildAppointmentsList() -> some View {
        // TODO: Implement correctly in the relevant ticket
        Text("Appointments List")
            .padding()
            .frame(maxWidth: .infinity)
    }
}

private extension AppointmentsContainerDisplayable {
    static var loading = AppointmentsContainerDisplayable(unassignedAppointments: Array(0..<5).map {
        UnassignedAppointmentItem(id: "\($0)",
                                  date: DateAndSlot(date: Date(), slot: CalendarSlot(id: UUID().uuidString,
                                                                                     startTime: Date(),
                                                                                     endTime: Date())),
                                  clientName: "Client Name")
    })
}

private extension DateAndSlot {

    private enum Labels {
        static let today = MKLocalizedString("appointments-container.unassigned-appoitment.today-date.title",
                                             comment: "The title for today date for unassigned appointment item in the main appointments screen")
        static let tomorrow = MKLocalizedString("appointments-container.unassigned-appoitment.tomorrow-date.title",
                                                comment: "The title for tomorrow date for unassigned appointment item in the main appointments screen")
    }

    func getUnassignedDateString() -> String {
        if Calendar.gregorian.isDateInToday(self.date) {
            return Labels.today
        } else if Calendar.gregorian.isDateInTomorrow(self.date) {
            return Labels.tomorrow
        } else if self.date > Date() && Calendar.gregorian.isDateInWeekend(self.date) {
            let weekday = Calendar.gregorian.component(.weekday, from: self.date)
            return Calendar.gregorian.weekdaySymbols[weekday - 1]
        }
        return date.toString(with: .short)
    }

    func getUnassignedTimeString() -> String {
        let dateInterval = DateInterval(start: self.slot.startTime, end: self.slot.endTime)
        return DateFormatter.shortTimeRangeFormatter.string(from: dateInterval) ?? ""
    }
}
