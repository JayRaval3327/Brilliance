// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import StylableSwiftUI
import SwiftUI

public extension HomeDisplayable.Widget {
    /// A built-in function that returns a widget that presents user's KPI information
    /// - Parameters:
    ///   - id: the ID of the widget
    ///   - title: Title of the widget
    ///   - items: user's KPI Items
    /// - Returns: a new KPI Widget
    static func buildKPIWidget(id: String = "kpi", title: String, items: [KPIWidgetView.Item]) -> Self {
        return HomeDisplayable.Widget(id: id, builder: KPIWidget(title: title, items: items))
    }
}

/// A built-in widget that presents user's KPI information
public struct KPIWidget: WidgetDisplayable {
    let title: String
    let items: [KPIWidgetView.Item]

    init(title: String, items: [KPIWidgetView.Item]) {
        self.title = title
        self.items = items
    }
    public func buildWidget() -> some View {
        return KPIWidgetView(title: self.title, items: self.items)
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
    private let items: [Item]

    public init(title: String, items: [Item]) {
        self.title = title
        self.items = items
    }

    public var body: some View {
        StylableGroup("activity-block") {
            VStack(alignment: .leading) {
                Text.title(self.title)
                HStack {
                    ForEach(Array(0..<items.count), id: \.self) { index in
                        VerticalLine().frame(height: 45)
                        self.buildKPIItem(self.items[index])
                    }
                }
            }
            .padding()
            .frame(height: 120)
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
