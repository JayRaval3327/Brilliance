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
            .setLoadingView { loadingData in
                self.buildContent(data: loadingData ?? .loadingDisplayable)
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

    private func buildContent(data: AppointmentsWidget) -> some View {
        VStack {
            Heading(title: data.title,
                    buttons: [self.viewAllButton],
                    variant: "action-right")
            if data.appointments.isEmpty {
                AuxiliaryView(viewModel: .emptyDataModel(title: Labels.emptyAppointmentsTitle,
                                                         subtitle: Labels.emptyAppointmentsSubtitle))
            } else {
                ForEach(data.appointments) { appointment in
                    Button {
                        self.onItemTapped(appointment.id)
                    } label: {
                        self.buildAppointmentView(appointment)
                    }
                }
            }
        }
    }

    private func buildAppointmentView(_ item: AppointmentWidgetItem) -> some View {
        StylableGroup("appointment-card") {
            HStack(alignment: .top) {
                VStack {
                    Group {
                        Text.title(item.timeSlotDescription)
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
}
