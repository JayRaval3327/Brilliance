// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import StylableSwiftUI
import SwiftUI
import MaisonKitUI

struct KPIWidgetView: View {

    private let dataHandler: WidgetDataHandler<KPIWidget>
    @State private var result: ResultState<KPIWidget, ErrorDisplayable> = .waiting
    @State private var shouldUpdate = true
    @Environment(\.isLoading) private var isRefreshing

    private enum Labels {
        static let retryButtonText = MKLocalizedString("widgets.kpi.buttons.retry.label",
                                                       comment: "Retry button label of the KPI widget")
        static let emptyKPIsTitle = MKLocalizedString("widgets.kpis.empty.title",
                                                      comment: "The title to show when there is no data in the kpi widget")
        static let emptyKPIsSubtitle = MKLocalizedString("widgets.kpis.empty.subtitle",
                                                         comment: "The subtitle to show when there is no data in the kpi widget")
    }

    private enum Constants {
        static let widgetHeight: CGFloat = 120
        static let lineHeight: CGFloat = 45
    }

    init(dataHandler: WidgetDataHandler<KPIWidget>) {
        self.dataHandler = dataHandler
        self.result = result
    }

    var body: some View {
        ResultStateViewBuilder(result: self.result)
            .setErroredAction(ButtonData(label: Labels.retryButtonText, action: self.retry))
            .setEmptyView {
                AuxiliaryView(viewModel: .emptyDataModel(title: Labels.emptyKPIsTitle,
                                                         subtitle: Labels.emptyKPIsSubtitle))
            }
            .setLoadingView {
                self.buildContent(title: "Loading...", items: .loading)
            }
            .buildContent { widget in
                self.buildContent(title: widget.title, items: widget.items)
            }
            .task(id: self.shouldUpdate) {
                guard self.shouldUpdate else { return }
                self.getItems()
            }
            .onChange(of: self.isRefreshing) { isRefreshing in
                self.shouldUpdate = isRefreshing
            }
    }

    private func getItems() {
        self.result = .loading(nil)
        self.dataHandler.fetchData(completion: { self.result = $0 })
        self.shouldUpdate = false
    }

    private func retry() {
        self.shouldUpdate = true
    }

    private func buildContent(title: String, items: [KPIWidgetItem]) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            Heading(title: title, showDivider: false)
                .padding(.horizontal)
            CarouselView(numberOfItems: items.count, itemAtIndex: { index, _ in
                Block(title: items[index].title, subtitle: items[index].subtitle)
            })
        }
        .style("background")
    }
}

extension KPIWidget: EmptyStateRepresentable {
    public var isEmpty: Bool { return self.items.isEmpty }
}

private extension Array where Element == KPIWidgetItem {
    static var loading: Self {
        return [
            KPIWidgetItem(title: "Loading", subtitle: "Loading 1"),
            KPIWidgetItem(title: "Load", subtitle: "Loading 2"),
            KPIWidgetItem(title: "Loadi", subtitle: "Loading 3"),
            KPIWidgetItem(title: "Loading", subtitle: "Loading 4"),
            KPIWidgetItem(title: "Loading", subtitle: "Loading 5")
        ]
    }
}
