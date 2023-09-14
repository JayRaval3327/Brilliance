// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import MaisonKitUI
import StylableSwiftUI

struct AppointmentsWidgetView: View {
    private let data: AppointmentsWidget
    private let dataHandler: WidgetDataHandler<[AppointmentWidgetItem]>
    private let onViewAllTapped: () -> Void
    private let onItemTapped: (AppointmentWidgetItem.ID) -> Void
    @State private var result: ResultState<[AppointmentWidgetItem], ErrorDisplayable> = .waiting
    @State private var shouldUpdate = true

    init(data: AppointmentsWidget,
         dataHandler: WidgetDataHandler<[AppointmentWidgetItem]>,
         onViewAllTapped: @escaping () -> Void,
         onItemTapped: @escaping (AppointmentWidgetItem.ID) -> Void) {
        self.data = data
        self.onViewAllTapped = onViewAllTapped
        self.onItemTapped = onItemTapped
        self.dataHandler = dataHandler
    }

    private enum Labels {
        static let viewAllButtonTitle = MKLocalizedString("widgets.appointments.see-all.title",
                                                          comment: "The text for the see all button title in appointments widget")
        static let retryButtonText = MKLocalizedString("widgets.appointments.buttons.retry.text",
                                                       comment: "The retry button text for appointment widget")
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
        .task(id: self.shouldUpdate) {
            guard self.shouldUpdate else { return }
            self.fetchAppointmentItems()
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

    private func buildItems() -> some View {
        ResultStateViewBuilder(result: self.result)
            .setLoadingView { loadingData in
                self.buildContent(appointments: loadingData ?? AppointmentWidgetItem.loadingDisplayable)
            }
            .setErroredAction(
                ButtonData(label: Labels.retryButtonText, action: self.retry)
            )
            .buildContent(self.buildContent)
    }

    private func retry() {
         self.shouldUpdate = true
    }

    private func buildContent(appointments: [AppointmentWidgetItem]) -> some View {
        ForEach(appointments) { appointment in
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
