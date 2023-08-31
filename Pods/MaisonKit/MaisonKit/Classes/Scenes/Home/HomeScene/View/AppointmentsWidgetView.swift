// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import MaisonKitUI
import StylableSwiftUI

struct AppointmentsWidgetView: View {
    private let data: AppointmentsWidget
    private let onViewAllTapped: () -> Void
    private let onItemTapped: (AppointmentWidgetItem.ID) -> Void

    init(data: AppointmentsWidget,
         onViewAllTapped: @escaping () -> Void,
         onItemTapped: @escaping (AppointmentWidgetItem.ID) -> Void) {
        self.data = data
        self.onViewAllTapped = onViewAllTapped
        self.onItemTapped = onItemTapped
    }

    private enum Labels {
        static let viewAllButtonTitle = MKLocalizedString("widgets.appointments.see-all.title",
                                                          defaultValue: "See all",
                                                          comment: "The text for the see all button title in appointments widget")
    }

    var body: some View {
        VStack(alignment: .leading) {
            Heading(title: self.data.title,
                    buttons: [self.viewAllButton],
                    variant: "action-right")
            self.buildItems()
        }
        .padding()
        .style("background")
    }

    private var viewAllButton: some View {
        Button(action: self.onViewAllTapped) {
            Text.title(Labels.viewAllButtonTitle)
        }
        .frame(maxWidth: .infinity, alignment: .trailing)
    }

    private func buildItems() -> some View {
        ForEach(self.data.appointments) { appointment in
            Button {
                self.onItemTapped(appointment.id)
            } label: {
                self.buildAppointmentView(appointment)
            }
        }
    }

    private func buildAppointmentView(_ item: AppointmentWidgetItem) -> some View {
        StylableGroup("appointment-card") {
            HStack(alignment: .top) {
                VStack {
                    Group {
                        Text.title(self.getTimeSlotString(from: item))
                        Text.body(item.subtitle)
                        Text.subtitle(item.advisor)
                            .padding(.top, 10)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                item.tag.makeView().eraseToAnyView()
            }
            .padding()
            .style("background")
        }
    }

    private func getTimeSlotString(from item: AppointmentWidgetItem) -> String {
        let startTime = item.startTime.formatted(date: .omitted, time: .shortened)
        let endTime = item.endTime.formatted(date: .omitted, time: .shortened)
        return String(format: "%@ - %@", startTime, endTime)
    }
}
