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
    ///   - handler: handler for the widget data
    /// - Returns: a new news Widget
    static func buildNewsWidget(id: String = "news", title: String, handler: WidgetDataHandler<[NewsWidgetView.Item]>) -> Self {
        return HomeDisplayable.Widget(id: id, builder: NewsWidget(title: title, handler: handler))
    }
}

/// A built-in widget that presents news information
public struct NewsWidget: WidgetDisplayable {
    /// The title in the heading of the widget
    public let title: String
    /// handler for the widget data
    private let handler: WidgetDataHandler<[NewsWidgetView.Item]>
    /// Creates a new `NewsWidget`
    /// - Parameters:
    ///   - title: The title in the heading of the widget
    ///   - handler: handler for the widget data
    public init(title: String, handler: WidgetDataHandler<[NewsWidgetView.Item]>) {
        self.title = title
        self.handler = handler
    }

    public func buildWidget() -> some View {
        return NewsWidgetView(title: self.title, handler: self.handler)
    }
}

/// A news widget view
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
        ///   - title: Title of the item
        ///   - image: image to display
        ///   - content: the description of the news item
        public init(id: String, title: String, image: ImageSource, content: String) {
            self.id = id
            self.title = title
            self.image = image
            self.content = content
        }
    }

    private enum Constants {
        static let itemWidth: CGFloat = 320
        static let imageHeight: CGFloat = 180
    }
    private enum Labels {
        static let retryButtonText = MKLocalizedString("widgets.news.buttons.retry.label",
                                                       comment: "Retry button label of the news widget")
    }

    private let title: String
    private let handler: WidgetDataHandler<[Item]>
    @State private var result: ResultState<[Item], ErrorDisplayable> = .waiting
    @State private var shouldUpdate = true

    /// Creates a new `NewsWidgetView`
    /// - Parameters:
    ///   - title: Title of the component
    ///   - handler: handler for the widget data
    public init(title: String, handler: WidgetDataHandler<[Item]>) {
        self.title = title
        self.handler = handler
    }

    public var body: some View {
        VStack {
            Heading(title: self.title, showDivider: false)
                .padding(.horizontal)
            ResultStateViewBuilder(result: self.result)
                .setErroredAction(ButtonData(label: Labels.retryButtonText, action: self.retry))
                .buildContent(self.buildContent)
        }
        .task(id: self.shouldUpdate) {
            guard self.shouldUpdate else { return }
            self.getItems()
        }
    }

    private func getItems() {
        self.result = .loading(nil)
        self.handler.fetchData(completion: { self.result = $0 })
        self.shouldUpdate = false
    }

    private func retry() {
        self.shouldUpdate = true
    }

    private func buildContent(items: [Item]) -> some View {
        CarouselView(numberOfItems: items.count) { index, _ in
            self.buildNewsItem(items[index])
                .frame(width: Constants.itemWidth)
        }
    }

    private func buildNewsItem(_ item: Item) -> some View {
        StylableGroup("tile") {
            VStack {
                MaisonKitImage(source: item.image)
                    .frame(height: Constants.imageHeight)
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
