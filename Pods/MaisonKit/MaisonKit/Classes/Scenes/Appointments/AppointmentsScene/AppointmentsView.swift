//  Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import MaisonKitUI

struct AppointmentsView: View {

    private enum Labels {
        static let viewAllUnassignedTitle = MKLocalizedString("appointments-screen.unassigned.toolbar.view-all-button",
                                                              comment: "The text to show for the view all unassined appointments button in the main appointments screen")
        static let viewAllAppointmentsTitle = MKLocalizedString("appointments-screen.upcoming.toolbar.view-all-button",
                                                                comment: "The text to show for the view all appointments button in the main appointments screen")
        static let upcomingFeedTitle = MKLocalizedString("appointments-screen.timeline.toolbar.title",
                                                         comment: "The toolbar title for showing the upcoming appointments count in the main appointments screen")
        static let emptyTitle = MKLocalizedString("appointments-screen.timeline.empty.title",
                                                  comment: "The title for the empty timeline state in the main appointments view")
        static let emptySubtitle = MKLocalizedString("appointments-screen.timeline.empty.subtitle",
                                                     comment: "The subtitle for the empty timeline state in the main appointments view")
    }

    private enum AccessibilityIdentifiers {
        static let unassignedToolbar = "unassigned_toolbar"
        static let appointmentToolbar = "appointment_toolbar"
    }

    @ObservedObject private var viewModel: AppointmentsViewModel

    init(viewModel: AppointmentsViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        ResultStateViewBuilder(result: self.viewModel.displayable)
            .setLoadingView {
                self.buildMain(displayable: AppointmentsDisplayable.loading)
            }
            .setErroredAction(ButtonData(label: GeneralErrorLabel.retryButtonTitle,
                                         icon: "icon-retry",
                                         action: self.viewModel.fetchAppointments))
            .buildContent(self.buildMain)
    }

    private func buildMain(displayable: AppointmentsDisplayable) -> some View {
        VStack(spacing: 0) {
            if Features.manager.isEnabled(.showUnassignedAppointment, defaultValue: false),
               Grants.manager.contains(.viewUnassignedAppointments) {
                self.buildUnassignedToolbar(itemsCount: displayable.unassignedAppointments.count)
                if !displayable.unassignedAppointments.isEmpty {
                    self.buildUnassinedList(appointments: displayable.unassignedAppointments)
                }
            }
            self.buildAppointmentsToolbar(itemsCount: displayable.futureAppointments.flatMap { $0.items }.count)
            MKList {
                self.buildAppointmentsList()
            }.layoutPriority(2)
        }
    }

    private func buildUnassignedToolbar(itemsCount: Int) -> some View {
        SearchToolbar(title: String(format: AppointmentTimelineEntryLabels.unassignedCount, itemsCount)) {
            if itemsCount > 0 {
                ToolbarButton(title: Labels.viewAllUnassignedTitle,
                              onTap: self.viewModel.presentUnassignedAppointments)
            }
        }
        .addStyledRowDivider(if: itemsCount == 0)
        .accessibilityIdentifier(AccessibilityIdentifiers.unassignedToolbar)
    }

    private func buildUnassinedList(appointments: [UnassignedAppointmentItem]) -> some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack {
                ForEach(appointments) { appointment in
                    Button(action: {
                        self.viewModel.presentAppointmentDetails(appointment.id)
                    }, label: {
                        Block(title: appointment.date.getUnassignedDateString(),
                              subtitle: appointment.clientName,
                              iconIdentifier: "icon-right",
                              body: appointment.date.getUnassignedTimeString())
                        .blockStyle(.action)
                        .frame(width: 95)
                    })
                }
            }
            .padding(.horizontal, 14)
            .padding(.bottom, 7)
        }
    }

    private func buildAppointmentsToolbar(itemsCount: Int) -> some View {
        SearchToolbar(title: String(format: Labels.upcomingFeedTitle, itemsCount)) {
            ToolbarButton(title: Labels.viewAllAppointmentsTitle,
                          onTap: self.viewModel.presentAssignedAppointments)
        }
        .addStyledRowDivider()
        .accessibilityIdentifier(AccessibilityIdentifiers.appointmentToolbar)
    }

    private func buildAppointmentsList() -> some View {
        TimelineView(timelineInfo: self.viewModel.timelineDisplayable,
                     selectedFilters: .constant([]),
                     filterTapped: { _ in },
                     onSelectTimelineEntry: self.viewModel.onSelectTimelineEntry(_:),
                     emptyDataModel: self.emptyViewModel)
        .padding(.horizontal)
    }

    private var emptyViewModel: AuxiliaryViewModel {
        return AuxiliaryViewModel(imageSource: .styledImage(identifier: "icon-lrg-appointment-booking"),
                                  title: Labels.emptyTitle,
                                  subtitle: Labels.emptySubtitle)
    }
}

private extension AppointmentsDisplayable {

    static var loading: AppointmentsDisplayable {
        let unassignedAppointments = Array(0..<5).map {
            UnassignedAppointmentItem(id: "\($0)",
                                      date: DateAndSlot(date: Date(), slot: CalendarSlot(id: UUID().uuidString,
                                                                                         startTime: Date(),
                                                                                         endTime: Date())),
                                      clientName: "Client Name")
        }
        return AppointmentsDisplayable(unassignedAppointments: unassignedAppointments,
                                       futureAppointments: [])
    }
}

private extension DateAndSlot {

    private enum Labels {
        static let today = MKLocalizedString("appointments-screen.unassigned-appoitment.today-date.title",
                                             comment: "The title for today date for unassigned appointment item in the main appointments screen")
        static let tomorrow = MKLocalizedString("appointments-screen.unassigned-appoitment.tomorrow-date.title",
                                                comment: "The title for tomorrow date for unassigned appointment item in the main appointments screen")
    }

    func getUnassignedDateString() -> String {
        // 1. if today: "Today"
        // 2. if tomorrow: "Tomorrow"
        // 3. if in the next days of this week: the weekday
        // 4. else: short date formatter
        if Calendar.gregorian.isDateInToday(self.date) {
            return Labels.today
        } else if Calendar.gregorian.isDateInTomorrow(self.date) {
            return Labels.tomorrow
        } else if self.date > Date() {
            let intervalOfWeek = Calendar.gregorian.dateInterval(of: .weekOfYear, for: Date())
            if let endOfWeek = intervalOfWeek?.end, self.date < endOfWeek {
                let weekday = Calendar.gregorian.component(.weekday, from: self.date)
                return Calendar.gregorian.weekdaySymbols[weekday - 1]
            }
        }
        return date.toString(with: .short)
    }

    func getUnassignedTimeString() -> String {
        let dateInterval = DateInterval(start: self.slot.startTime, end: self.slot.endTime)
        return DateFormatter.shortTimeRangeFormatter.string(from: dateInterval) ?? ""
    }
}
