//  Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import MaisonKitUI
import StylableSwiftUI

struct UnassignedAppointmentsView: View {
    private enum Labels {
        static let filterTitle = MKLocalizedString("unassigned-appointments.toolbar.filter.button",
                                                   comment: "The text to show for the filter unassined appointments button in the unassigned appointments screen")
    }

    private enum AccessibilityIdentifiers {
        static let unasignedAppointmentsList = "unassigned_timeline_list"
    }

    @ObservedObject private var viewModel: UnassignedAppointmentsViewModel

    init(viewModel: UnassignedAppointmentsViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        ResultStateViewBuilder(result: self.viewModel.timelineDisplayable)
            .setLoadingView {
                self.buildBody()
            }
            .setErroredAction(ButtonData(label: GeneralErrorLabel.retryButtonTitle,
                                         icon: "icon-retry",
                                         action: {
                self.viewModel.fetchTimelineDetails(newFilters: [:])
            }))
            .buildContent { displayable in
                self.buildBody(displayable: displayable)
            }
    }

    @ViewBuilder
    private func buildBody(displayable: TimelineDisplayable? = nil) -> some View {
        VStack {
            self.filterToolbar(itemsCount: displayable?.sections.flatMap({$0.items}).count ?? 0)
            MKList {
                TimelineView(timelineInfo: self.viewModel.timelineDisplayable,
                             selectedFilters: .constant([]),
                             filterTapped: { _ in },
                             onSelectTimelineEntry: self.viewModel.onSelectTimelineEntry(_:))
                .padding(.horizontal)
                .accessibilityIdentifier(AccessibilityIdentifiers.unasignedAppointmentsList)
            }
        }
    }
    @ViewBuilder
    private func filterToolbar(itemsCount: Int) -> some View {
        ResultStateViewBuilder(result: self.viewModel.filters)
            .setLoadingView {
                self.filterView(itemsCount: 5)
            }
            .buildContent { _ in
                self.filterView(itemsCount: itemsCount)
            }
    }

    @ViewBuilder
    private func filterView(itemsCount: Int) -> some View {
        SearchToolbar(title: String(format: AppointmentTimelineEntryLabels.unassignedCount, itemsCount)) {
            ToolbarButton(title: Labels.filterTitle,
                          icon: .styledImage(identifier: "icon-filters"),
                          onTap: self.viewModel.didTapFilter)
        }
        .addStyledRowDivider()
    }
}
