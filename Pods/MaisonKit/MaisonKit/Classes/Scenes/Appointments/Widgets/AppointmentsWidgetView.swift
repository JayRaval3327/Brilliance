// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import MaisonKitUI
import StylableSwiftUI

struct AppointmentsWidgetView: View {
    private let dataHandler: WidgetDataHandler<[AppointmentWidgetItem]>
    private let onViewAllTapped: () -> Void
    private let onItemTapped: (AppointmentWidgetItem.ID) -> Void
    private let title: String
    @State private var result: ResultState<[AppointmentWidgetItem], ErrorDisplayable> = .waiting
    @State private var shouldUpdate = true
    @Environment(\.isLoading) private var isRefreshing

    init(title: String,
         dataHandler: WidgetDataHandler<[AppointmentWidgetItem]>,
         onViewAllTapped: @escaping () -> Void,
         onItemTapped: @escaping (AppointmentWidgetItem.ID) -> Void) {
        self.title = title
        self.onViewAllTapped = onViewAllTapped
        self.onItemTapped = onItemTapped
        self.dataHandler = dataHandler
    }

    private enum Labels {
        static let viewAllButtonTitle = MKLocalizedString("widgets.appointments.see-all.title",
                                                          comment: "The text for the see all button title in appointments widget")
        static let retryButtonText = MKLocalizedString("widgets.appointments.buttons.retry.text",
                                                       comment: "The retry button text for appointment widget")
        static let emptyAppointmentsTitle = MKLocalizedString("widgets.appointments.empty.title",
                                                              comment: "The title to show when there are no appointments in the appointments widget")
        static let emptyAppointmentsSubtitle = MKLocalizedString("widgets.appointments.empty.subtitle",
                                                                 comment: "The subtitle to show when there are no appointments in the appointments widget")
    }

    var body: some View {
        ResultStateViewBuilder(result: self.result)
            .setLoadingView { loadingData in
                self.buildContent(appointments: loadingData ?? .loading)
            }
            .setErroredAction(
                ButtonData(label: Labels.retryButtonText, action: self.retry)
            )
            .buildContent(self.buildContent)
            .padding()
            .task(id: self.shouldUpdate) {
                guard self.shouldUpdate else { return }
                self.fetchAppointmentItems()
            }
            .onChange(of: self.isRefreshing) { isRefreshing in
                self.shouldUpdate = isRefreshing
            }
    }

    private func fetchAppointmentItems() {
        self.result = .loading(nil)
        self.dataHandler.fetchData(completion: { self.result = $0 })
        self.shouldUpdate = false
    }

    private var viewAllButton: some View {
        Button(action: self.onViewAllTapped) {
            Text.title(Labels.viewAllButtonTitle)
        }
        .frame(maxWidth: .infinity, alignment: .trailing)
    }

    private func retry() {
         self.shouldUpdate = true
    }

    private func buildContent(appointments: [AppointmentWidgetItem]) -> some View {
        VStack {
            Heading(title: self.title,
                    buttons: [self.viewAllButton],
                    variant: "action-right")
            if appointments.isEmpty {
                AuxiliaryView(viewModel: .emptyDataModel(title: Labels.emptyAppointmentsTitle,
                                                         subtitle: Labels.emptyAppointmentsSubtitle))
            } else {
                ForEach(appointments) { appointment in
                    Button {
                        self.onItemTapped(appointment.id)
                    } label: {
                        Appointment(title: appointment.timeSlotDescription, body: appointment.subtitle, subtitle: appointment.advisor, tag: appointment.tag)
                    }
                }
            }
        }
    }
}

extension Array where Element == AppointmentWidgetItem {
    static var loading: Self {
        return [
            AppointmentWidgetItem(id: "loading-1",
                                  startTime: .now,
                                  endTime: .now,
                                  subtitle: "Subtitle",
                                  advisor: "Advisor",
                                  tag: "Tag"),
            AppointmentWidgetItem(id: "loading-2",
                                  startTime: .now,
                                  endTime: .now,
                                  subtitle: "Subtitle",
                                  advisor: "Advisor",
                                  tag: "Tag"),
            AppointmentWidgetItem(id: "loading-2",
                                  startTime: .now,
                                  endTime: .now,
                                  subtitle: "Subtitle",
                                  advisor: "Advisor",
                                  tag: "Tag")
        ]
    }
}
