//  Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import MaisonKitUI

struct AppointmentsContainerView: View {

    private enum Labels {
        static let unassignedCount = MKLocalizedString("appointments-container.unassigned.toolbar.appointments-count.title",
                                                       comment: "The toolbar title for showing the unassigned appointments count in the main appointments screen")
        static let viewAllTitle = MKLocalizedString("appointments-container.unassigned.toolbar.view-all-button",
                                                    comment: "The text to show for the view all unassined appointments button in the main appointments screen")
        static let upcomingFeed = MKLocalizedString("appointments-container.timeline.toolbar.title",
                                                    comment: "The text to show the title of the timeline feed.")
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
        Toolbar(content: {
            HStack {
                Text(String(format: Labels.unassignedCount, itemsCount))
                    .style("title")
                Spacer()
                ToolbarButton(title: Labels.viewAllTitle,
                              onTap: self.viewModel.presentUnassignedAppointments)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
        }, variant: .search)
    }

    private func buildUnassinedList(appointments: [UnassignedAppointmentItem]) -> some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack {
                ForEach(appointments) { appointment in
                    BlockAction(title: appointment.date.getUnassignedDateString(),
                                subtitle: appointment.clientName,
                                actionTitle: appointment.date.getUnassignedTimeString(),
                                iconIdentifier: "icon-right",
                                onTap: { self.viewModel.presentAppointmentDetails(appointment.id) })
                    .frame(width: 95, height: 80)
                }
            }
            .padding(.horizontal, 14)
        }
        .padding(.bottom, 14)
    }

    private func buildAppointmentsToolbar() -> some View {
        Toolbar(content: {
            HStack {
                Text(Labels.upcomingFeed)
                    .style("title")
                Spacer()
                ToolbarButton(title: Labels.viewAllTitle,
                              onTap: self.viewModel.presentAssignedAppointments)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
        }, variant: .search)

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
