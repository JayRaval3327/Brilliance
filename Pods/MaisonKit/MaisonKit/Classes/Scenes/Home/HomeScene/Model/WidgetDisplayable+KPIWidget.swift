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
    static func buildKPIWidget(id: String = "kpi", title: String, handler: WidgetDataHandler<[KPIWidgetView.Item]>) -> Self {
        return HomeDisplayable.Widget(id: id, builder: KPIWidget(title: title, dataHandler: handler))
    }
}

/// A built-in widget that presents user's KPI information
public struct KPIWidget: WidgetDisplayable {
    let title: String
    private let dataHandler: WidgetDataHandler<[KPIWidgetView.Item]>

    init(title: String, dataHandler: WidgetDataHandler<[KPIWidgetView.Item]>) {
        self.title = title
        self.dataHandler = dataHandler
    }

    public func buildWidget() -> some View {
        return KPIWidgetView(title: self.title, dataHandler: self.dataHandler)
    }
}

public struct KPIWidgetView: View {

    public struct Item {
        let title: String
        let subtitle: String

        public init(title: String, subtitle: String) {
            self.title = title
            self.subtitle = subtitle
        }
    }

    private let title: String
    private let dataHandler: WidgetDataHandler<[Item]>
    @State private var result: ResultState<[Item], ErrorDisplayable> = .waiting
    @State private var shouldUpdate = true

    private enum Labels {
        static let retryButtonText = MKLocalizedString("widgets.kpi.buttons.retry.label",
                                                       comment: "Retry button label of the KPI widget")
    }

    private enum Constants {
        static let widgetHeight: CGFloat = 120
        static let lineHeight: CGFloat = 45
    }

    public init(title: String, dataHandler: WidgetDataHandler<[Item]>) {
        self.title = title
        self.dataHandler = dataHandler
        self.result = result
    }

    public var body: some View {
        ResultStateViewBuilder(result: self.result)
            .setErroredAction(ButtonData(label: Labels.retryButtonText, action: self.retry))
            .buildContent(self.buildContent)
            .task(id: self.shouldUpdate) {
                guard self.shouldUpdate else { return }
                self.getItems()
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

    private func buildContent(items: [Item]) -> some View {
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

    private func buildKPIItem(_ item: Item) -> some View {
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
