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

    private let handler: WidgetDataHandler<NewsWidget>
    private let onItemSelected: (NewsWidgetItem) -> Void
    @State private var result: ResultState<NewsWidget, ErrorDisplayable> = .waiting
    @State private var shouldUpdate = true
    @Environment(\.isLoading) private var isRefreshing: Bool

    init(handler: WidgetDataHandler<NewsWidget>, onItemSelected: @escaping (NewsWidgetItem) -> Void) {
        self.handler = handler
        self.onItemSelected = onItemSelected
    }

    public var body: some View {
        ResultStateViewBuilder(result: self.result)
            .setEmptyView {
                AuxiliaryView(viewModel: .emptyDataModel(title: Labels.emptyNewsTitle,
                                                         subtitle: Labels.emptyNewsSubtitle))
            }
            .setLoadingView {
                self.buildContent(title: "Loading...", items: .loading)
            }
            .setErroredAction(ButtonData(label: Labels.retryButtonText, action: self.retry))
            .buildContent {
                self.buildContent(title: $0.title, items: $0.items)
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

    private func buildContent(title: String, items: [NewsWidgetItem]) -> some View {
        VStack(spacing: 0) {
            Heading(title: title, showDivider: false)
                .padding(.horizontal)
            CarouselView(numberOfItems: items.count) { index, _ in
                Button {
                    self.onItemSelected(items[index])
                } label: {
                    self.buildNewsItem(items[index])
                        .frame(width: Constants.itemWidth)
                }
            }
        }
    }

    private func buildNewsItem(_ item: NewsWidgetItem) -> some View {
        StylableGroup("tile") {
            VStack {
                Group {
                    if let image = item.image {
                        MaisonKitImage(source: image)
                    } else {
                        Color.clear
                    }
                }
                .frame(height: Constants.imageHeight)
                .asImageBackground()

                VStack(alignment: .leading) {
                    Text.title(item.title)
                    if let subtitle = item.subtitle {
                        Text.subtitle(subtitle)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .topLeading)
            }
        }
    }
}

extension NewsWidget: EmptyStateRepresentable {
    public var isEmpty: Bool { return self.items.isEmpty }
}

private extension Array where Element == NewsWidgetItem {
    static var loading: Self {
        return [
            NewsWidgetItem(id: UUID().uuidString,
                           title: "Loading item 1",
                           image: nil,
                           content: "Content"),
            NewsWidgetItem(id: UUID().uuidString,
                           title: "Loading item 2",
                           image: nil,
                           content: "Content"),
            NewsWidgetItem(id: UUID().uuidString,
                           title: "Loading item 3",
                           image: nil,
                           content: "Content")
        ]
    }
}
