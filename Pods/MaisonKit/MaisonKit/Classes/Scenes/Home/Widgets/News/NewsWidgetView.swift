// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI
import MaisonKitUI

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
        }
    }
}
