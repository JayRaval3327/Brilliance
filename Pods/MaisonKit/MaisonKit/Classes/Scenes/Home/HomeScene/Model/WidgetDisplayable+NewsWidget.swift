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
    static func buildNewsWidget(id: String = "news", title: String, handler: WidgetDataHandler<[NewsWidgetItem]>) -> Self {
        return HomeDisplayable.Widget(id: id, builder: NewsWidget(title: title, handler: handler))
    }
}

/// A built-in widget that presents news information
public struct NewsWidget: WidgetDisplayable {
    /// The title in the heading of the widget
    public let title: String
    /// handler for the widget data
    private let handler: WidgetDataHandler<[NewsWidgetItem]>
    /// Creates a new `NewsWidget`
    /// - Parameters:
    ///   - title: The title in the heading of the widget
    ///   - handler: handler for the widget data
    public init(title: String, handler: WidgetDataHandler<[NewsWidgetItem]>) {
        self.title = title
        self.handler = handler
    }

    public func buildWidget() -> some View {
        return NewsWidgetView(title: self.title, handler: self.handler)
    }
}

public struct NewsWidgetItem {
    /// The item's ID
    let id: String
    /// The article's title
    let title: String
    /// The image to display that is related to the article
    let image: ImageSource
    /// The description (for example, a summary of the article)
    let content: String
    /// The link to redirect to the article's details
    let url: URL?
    /// Creates a news article
    /// - Parameters:
    ///   - id: The item's ID
    ///   - title: Description of the article
    ///   - image: The image to display that is related to the article
    ///   - content: the description (for example, a summary of the article)
    ///   - url: The link to redirect to the article's details
    public init(id: String, title: String, image: ImageSource, content: String, url: URL? = nil) {
        self.id = id
        self.title = title
        self.image = image
        self.content = content
        self.url = url
    }
}

/// A news widget view
struct NewsWidgetView: View {
    private enum Constants {
        static let itemWidth: CGFloat = 320
        static let imageHeight: CGFloat = 180
    }
    private enum Labels {
        static let retryButtonText = MKLocalizedString("widgets.news.buttons.retry.label",
                                                       comment: "Retry button label of the news widget")
        static let emptyNewsTitle = MKLocalizedString("widgets.news.empty.title",
                                                      comment: "The title to show when there are no articles in the news widget")
        static let emptyNewsSubtitle = MKLocalizedString("widgets.news.empty.subtitle",
                                                         comment: "The subtitle to show when there are no articles in the news widget")
    }

    private let title: String
    private let handler: WidgetDataHandler<[NewsWidgetItem]>
    private let urlOpener: URLOpener
    @State private var result: ResultState<[NewsWidgetItem], ErrorDisplayable> = .waiting
    @State private var shouldUpdate = true
    @Environment(\.isLoading) private var isRefreshing: Bool

    init(title: String, handler: WidgetDataHandler<[NewsWidgetItem]>, urlOpener: URLOpener = UIApplication.shared) {
        self.title = title
        self.handler = handler
        self.urlOpener = urlOpener
    }

    public var body: some View {
        VStack {
            Heading(title: self.title, showDivider: false)
                .padding(.horizontal)
            ResultStateViewBuilder(result: self.result)
                .setEmptyView {
                    AuxiliaryView(viewModel: .emptyDataModel(title: Labels.emptyNewsTitle,
                                                             subtitle: Labels.emptyNewsSubtitle))
                }
                .setErroredAction(ButtonData(label: Labels.retryButtonText, action: self.retry))
                .buildContent(self.buildContent)
        }
        .task(id: self.shouldUpdate) {
            guard self.shouldUpdate else { return }
            self.getItems()
        }
        .onChange(of: self.isRefreshing) { self.shouldUpdate = $0 }
    }

    private func getItems() {
        self.result = .loading(nil)
        self.handler.fetchData(completion: { self.result = $0 })
        self.shouldUpdate = false
    }

    private func retry() {
        self.shouldUpdate = true
    }

    private func buildContent(items: [NewsWidgetItem]) -> some View {
        CarouselView(numberOfItems: items.count) { index, _ in
            Button {
                self.openLink(url: items[index].url)
            } label: {
                self.buildNewsItem(items[index])
                    .frame(width: Constants.itemWidth)
            }
        }
    }

    private func openLink(url: URL?) {
        if let url, self.urlOpener.canOpenURL(url) {
            self.urlOpener.open(url, options: [:], completionHandler: nil)
        }
    }

    private func buildNewsItem(_ item: NewsWidgetItem) -> some View {
        StylableGroup("tile") {
            VStack {
                MaisonKitImage(source: item.image)
                    .frame(height: Constants.imageHeight)
                    .asImageBackground()
                VStack(alignment: .leading) {
                    Text.title(item.title)
                    Text.subtitle(item.content)
                        .lineLimit(5)
                }
                .frame(maxWidth: .infinity, alignment: .topLeading)
            }
            .frame(maxHeight: .infinity, alignment: .top)
        }
    }
}
