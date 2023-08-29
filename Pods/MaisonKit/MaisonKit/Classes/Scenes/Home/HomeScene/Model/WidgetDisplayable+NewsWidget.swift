// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import StylableSwiftUI
import SwiftUI
import MaisonKitUI

public extension HomeDisplayable.Widget {
    /// A built-in function that returns a widget that presents news information
    /// - Parameters:
    ///   - id: the ID of the widget
    ///   - title: Title of the widget
    ///   - items: news Items
    /// - Returns: a new news Widget
    static func buildNewsWidget(id: String = "news", title: String, items: [NewsWidgetView.Item]) -> Self {
        return HomeDisplayable.Widget(id: id, builder: NewsWidget(title: title, items: items))
    }
}

/// A built-in widget that presents news information
struct NewsWidget: WidgetDisplayable {
    let title: String
    let items: [NewsWidgetView.Item]
    
    init(title: String, items: [NewsWidgetView.Item]) {
        self.title = title
        self.items = items
    }
    
    public func buildWidget() -> some View {
        return NewsWidgetView(title: self.title, items: self.items)
    }
}

public struct NewsWidgetView: View {
    
    public struct Item {
        /// The item's ID
        let id: String
        /// Title of the item
        let title: String
        /// image to display
        let image: ImageSource
        /// The description of the news item
        let content: String
        /// Creates a news item for the news widghet
        /// - Parameters:
        ///   - id: The item's ID
        ///   - content: the description of the news item
        ///   - image: image to display
        ///   - title: Title of the item
        public init(id: String, title: String, image: ImageSource, content: String) {
            self.id = id
            self.title = title
            self.image = image
            self.content = content
        }
    }
    
    private enum Constants {
        static let itemWidth: CGFloat = 320
    }

    private let title: String
    private let items: [Item]
    
    /// Creates a new `NewsWidgetView`
    /// - Parameters:
    ///   - title: Title of the component
    ///   - items: The news widget items to display
    public init(title: String, items: [Item]) {
        self.title = title
        self.items = items
    }
    
    public var body: some View {
        VStack {
            Heading(title: self.title, showDivider: false)
                .padding(.horizontal)
            CarouselView(numberOfItems: self.items.count) { index, _ in
                self.buildNewsItem(self.items[index])
                    .frame(width: Constants.itemWidth)
            }
        }
    }
    
    private func buildNewsItem(_ item: Item) -> some View {
        StylableGroup("tile") {
            VStack {
                MaisonKitImage(source: item.image)
                    .frame(height: 180)
                    .asImageBackground()
                VStack(alignment: .leading) {
                    Text.title(item.title)
                    Text.subtitle(item.content)
                        .lineLimit(3)
                }
            }
        }
    }
}
