// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import StylableSwiftUI
import SwiftUI
import MaisonKitUI

public extension HomeDisplayable.Widget {
    /// A built-in function that returns a widget that presents user's KPI information
    /// - Parameters:
    ///   - id: the ID of the widget
    ///   - title: Title of the widget
    ///   - handler: The data handler for the KPI Widget
    /// - Returns: a new KPI Widget
    static func buildKPIWidget(id: String = "kpi", title: String, handler: WidgetDataHandler<[KPIWidgetItem]>) -> Self {
        return HomeDisplayable.Widget(id: id, builder: KPIWidget(title: title, dataHandler: handler))
    }
}

/// A built-in widget that presents user's KPI information
public struct KPIWidget: WidgetDisplayable {
    private let title: String
    private let dataHandler: WidgetDataHandler<[KPIWidgetItem]>

    init(title: String, dataHandler: WidgetDataHandler<[KPIWidgetItem]>) {
        self.title = title
        self.dataHandler = dataHandler
    }

    public func buildWidget() -> some View {
        return KPIWidgetView(title: self.title, dataHandler: self.dataHandler)
    }
}

public struct KPIWidgetItem {
    /// The name/title of the KPI
    let title: String
    /// The lower text under the KPI
    let subtitle: String

    /// Creates a new `KPIWidgetItem`
    /// - Parameters:
    ///   - title: The name/title of the KPI
    ///   - subtitle: The value that appears as text under the KPI
    public init(title: String, subtitle: String) {
        self.title = title
        self.subtitle = subtitle
    }
}

struct KPIWidgetView: View {
    private let title: String
    private let dataHandler: WidgetDataHandler<[KPIWidgetItem]>
    @State private var result: ResultState<[KPIWidgetItem], ErrorDisplayable> = .waiting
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

    init(title: String, dataHandler: WidgetDataHandler<[KPIWidgetItem]>) {
        self.title = title
        self.dataHandler = dataHandler
        self.result = result
    }

    public var body: some View {
        ResultStateViewBuilder(result: self.result)
            .setErroredAction(ButtonData(label: Labels.retryButtonText, action: self.retry))
            .setEmptyView {
                AuxiliaryView(viewModel: .emptyDataModel(title: Labels.emptyKPIsTitle,
                                                         subtitle: Labels.emptyKPIsSubtitle))
            }
            .buildContent(self.buildContent)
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

    private func buildContent(items: [KPIWidgetItem]) -> some View {
        StylableGroup("activity-block") {
            VStack(alignment: .leading) {
                Text.title(self.title)
                HStack {
                    ForEach(Array(0..<items.count), id: \.self) { index in
                        VerticalLine().frame(height: Constants.lineHeight)
                        self.buildKPIItem(items[index])
                    }
                }
            }
            .padding()
            .frame(height: Constants.widgetHeight)
            .frame(maxWidth: .infinity)
            .style("background")
        }
    }

    private func buildKPIItem(_ item: KPIWidgetItem) -> some View {
        StylableGroup("activity-stats") {
            VStack(alignment: .leading) {
                Text.title(item.title)
                Text.subtitle(item.subtitle)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .style("background")
        }
    }
}
