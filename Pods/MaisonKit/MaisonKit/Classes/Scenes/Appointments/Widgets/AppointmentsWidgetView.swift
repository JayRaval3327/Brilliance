// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import MaisonKitUI
import StylableSwiftUI

struct AppointmentsWidgetView: View {
    private let dataHandler: WidgetDataHandler<AppointmentsWidget>
    private let onViewAllTapped: () -> Void
    private let onItemTapped: (AppointmentWidgetItem.ID) -> Void
    @State private var result: ResultState<AppointmentsWidget, ErrorDisplayable> = .waiting
    @State private var shouldUpdate = true
    @Environment(\.isLoading) private var isRefreshing

    init(dataHandler: WidgetDataHandler<AppointmentsWidget>,
         onViewAllTapped: @escaping () -> Void,
         onItemTapped: @escaping (AppointmentWidgetItem.ID) -> Void) {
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
            .setLoadingView {
                self.buildContent(title: "Loading...", appointments: .loading)
            }
            .setErroredAction(
                ButtonData(label: Labels.retryButtonText, action: self.retry)
            )
            .buildContent { widget in
                self.buildContent(title: widget.title, appointments: widget.appointments)
            }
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

    private func buildContent(title: String, appointments: [AppointmentWidgetItem]) -> some View {
        VStack(spacing: 0) {
            Heading(title: title,
                    buttons: [self.viewAllButton],
                    variant: "action-right")
            if appointments.isEmpty {
                AuxiliaryView(viewModel: .emptyDataModel(title: Labels.emptyAppointmentsTitle,
                                                         subtitle: Labels.emptyAppointmentsSubtitle))
            } else {
                VStack {
                    ForEach(appointments) { appointment in
                        Button {
                            self.onItemTapped(appointment.id)
                        } label: {
                            Appointment(title: appointment.timeSlotDescription, body: appointment.subtitle, subtitle: appointment.client, tag: appointment.tag)
                        }
                    }
                }
            }
        }
    }
}

extension AppointmentsWidget: EmptyStateRepresentable {
    public var isEmpty: Bool { return self.appointments.isEmpty }
}

extension Array where Element == AppointmentWidgetItem {
    static var loading: Self {
        return [
            AppointmentWidgetItem(id: "loading-1",
                                  startTime: .now,
                                  endTime: .now,
                                  subtitle: "Subtitle",
                                  client: "Advisor",
                                  tag: "Tag"),
            AppointmentWidgetItem(id: "loading-2",
                                  startTime: .now,
                                  endTime: .now,
                                  subtitle: "Subtitle",
                                  client: "Advisor",
                                  tag: "Tag"),
            AppointmentWidgetItem(id: "loading-3",
                                  startTime: .now,
                                  endTime: .now,
                                  subtitle: "Subtitle",
                                  client: "Advisor",
                                  tag: "Tag")
        ]
    }
}
