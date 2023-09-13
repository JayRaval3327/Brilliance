//  Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import MaisonKitUI
import StylableSwiftUI

struct UnassignedAppointmentsView: View {
    private enum Labels {
        static let unassignedCount = MKLocalizedString("unassigned-appointments.toolbar.appointments-count.title",
                                                       comment: "The toolbar title for showing the unassigned appointments count in the unassigned appointments screen")
        static let filterTitle = MKLocalizedString("unassigned-appointments.toolbar.filter.button",
                                                   comment: "The text to show for the filter unassined appointments button in the unassigned appointments screen")
    }

    @ObservedObject private var viewModel: UnassignedAppointmentsViewModel

    init(viewModel: UnassignedAppointmentsViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        ResultStateViewBuilder(result: self.viewModel.timelineDisplayable)
            .setLoadingView({
                self.buildBody()
            })
            .buildContent { displayable in
                self.buildBody(displayable: displayable)
            }
    }

    @ViewBuilder
    private func buildBody(displayable: TimelineDisplayable? = nil) -> some View {
        MKList {
            self.filterToolbar(itemcount: displayable?.sections.flatMap({$0.items}).count ?? 0)
            TimelineView(timelineInfo: self.viewModel.timelineDisplayable,
                         selectedFilters: .constant([]),
                         filterTapped: { _ in },
                         onSelectTimelineEntry: self.viewModel.onSelectTimelineEntry(_:))
            .padding(.horizontal)
        }
    }
    @ViewBuilder
    private func filterToolbar(itemcount: Int) -> some View {
        ResultStateViewBuilder(result: self.viewModel.filters)
            .setLoadingView {
                self.filterView(itemCount: 5)
            }
            .buildContent { _ in
                self.filterView(itemCount: itemcount)
            }
    }

    @ViewBuilder
    private func filterView(itemCount: Int) -> some View {
        Toolbar(content: {
            HStack {
                Text(String(format: String(format: Labels.unassignedCount, itemCount)))
                    .style("title")
                Spacer()
                ToolbarButton(title: Labels.filterTitle,
                              icon: .styledImage(identifier: "icon-filters"),
                              onTap: self.viewModel.didTapFilter)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
        }, variant: .search)
        .addStyledRowDivider()
    }
}
