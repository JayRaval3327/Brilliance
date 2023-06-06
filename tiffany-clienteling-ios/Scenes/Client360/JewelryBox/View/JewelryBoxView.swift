//
//  JewelryBoxView.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 04/05/2023.
//

import SwiftUI
import MaisonKit
import StylableSwiftUI
//import MaisonKitUI

extension NumberFormatter {
    static var percentFormatter: NumberFormatter {
        let formatter = NumberFormatter()
        formatter.maximumFractionDigits = 1
        formatter.minimumFractionDigits = 1
        formatter.numberStyle = .percent
        formatter.multiplier = 1
        return formatter
    }
}

final class PreviewManager {
    static var isRunningPreviews: Bool {
        ProcessInfo.processInfo.environment["XCODE_RUNNING_FOR_PREVIEWS"] == "1"
    }
}

struct JewelryBoxView: View {
    @ObservedObject private var viewModel: JewelryBoxViewModel
    @State private var selection: Int = 0
    private enum Labels {
        static let sortTitle = MKLocalizedString("jewelry-box.toolbar.sort.title", comment: "The text to show on the sort button in jewelry box")
        static let toolbarTitle = MKLocalizedString("jewelry-box.toolbar.title", comment: "The title of the jewelry box toolbar")
    }
    
    init(viewModel: JewelryBoxViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        self.buildMainView()
    }
    
    private func buildMainView() -> some View {
        MKList {
            VStack {
                self.buildStatsView()
                self.buildPurchaseList()
                Spacer()
            }
        }
        .task {
            _ = await [self.viewModel.fetchStats(),
                       self.viewModel.fetchPurchases()]
        }
    }
    
    @ViewBuilder
    private func buildPurchaseList() -> some View {
        ResultStateViewBuilder(result: viewModel.purchases)
            .setWaitingView {
                LazyVGrid(columns: [GridItem(), GridItem()]) {
                    ForEach(0..<10) { index in
                        self.buildPurchaseCard(source: .styledImage(identifier: "logo"))
                            .redacted(reason: .placeholder)
                            .frame(height: 175)
                    }
                }
                .padding()
            }
            .buildContent { purchases in
                VStack {
                    self.buildToolbar()
                    FiltersView(filters: purchases.filters,
                                didTapFilter: self.viewModel.didTapFilter,
                                selectedFilters: self.$viewModel.selectedFilters)
                    self.buildImageGrid()
                }
            }
    }

    @ViewBuilder
    private func buildImageGrid() -> some View {
        let columns = [GridItem(), GridItem()]
        LazyVGrid(columns: columns) {
            ForEach(MockData.getMockImages(), id: \.self) { url in
                self.buildPurchaseCard(source: .url(url))
            }
        }
        .padding(.horizontal)
    }
    
    @ViewBuilder
    private func buildToolbar() -> some View {
        HStack {
            StylableGroup("heading") {
                Text(Labels.toolbarTitle)
                    .style("title")
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            Button(action: self.viewModel.openSortScreen) {
                MaisonKitImage(source: .styledImage(identifier: "icon-sort"))
                    .frame(width: 20, height: 20)
                Text(Labels.sortTitle)
            }
            .buttonStyle(.plain)
            .style("button-toolbar/title")
        }
        .padding(.horizontal)
    }
    
    @ViewBuilder
    private func buildPurchaseCard(source: ImageSource) -> some View {
        StylableGroup("box-purchase-thumbnail") {
            VStack(alignment: .leading) {
                MaisonKitImage(source: source)
                    .frame(height: 175)
                    .asImageBackground()
                Text("Lynn Pendant")
                    .style("title")
            }
        }
    }
    
    @ViewBuilder
    private func buildStatsView() -> some View {
        ResultStateViewBuilder(result: viewModel.stats)
            .buildContent { breakdown in
                StylableGroup("jewelry-box") {
                    VStack {
                        TabView(selection: self.$selection) {
                            ForEach(breakdown.cards) { card in
                                switch card {
                                case .graph(let graph):
                                    self.buildGraphCard(graph)
                                        .padding()
                                case .list(let list):
                                    self.buildListCard(list)
                                        .padding()
                                case .custom(let custom):
                                    custom.content()
                                        .eraseToAnyView()
                                }
                            }
                        }
                        .indexViewStyle(.page(backgroundDisplayMode: .never))
                        .tabViewStyle(.page(indexDisplayMode: .never))
                        .frame(height: 250)
                        PageIndicatorView(total: breakdown.cards.count, currentIndex: self.$selection)
                    }
                }
            }
    }
    
    private func buildListCard(_ data: JewelryBoxBreakdonDisplayable.ListCard) -> some View {
        VStack(alignment: .leading, spacing: 3) {
            TitleStatView(text: data.title)
            if let subtitle = data.subtitle {
                BodyStatView(text: subtitle)
                    .padding(.bottom)
            }
            CategoriesStatView(items: zip(data.items, [.red, .blue, .green, .yellow]).map { item, color in
                    .init(color: color,
                          title: item.title,
                          subtitle: "",
                          style: .leading)
            })
        }.wrappedInStatView(variant: nil)
    }
    
    private func buildGraphCard(_ graph: JewelryBoxBreakdonDisplayable.GraphCard) -> some View {
        StylableGroup("block-stat") {
            let categories = zip(graph.items, [.red, .blue, .green, .yellow]).map { item, color in
                GaugeView.Value(value: item.value,
                                color: color,
                                title: item.title,
                                subtitle: item.subtitle ?? "")
            }
            GaugeView(data: GaugeView.Data(title: graph.title,
                                           value: graph.title,
                                           subtitle: graph.subtitle ?? "",
                                           categories: categories),
                      lineWidth: 10,
                      bottomPadding: 20)
        }
    }
}

#if DEBUG
struct JewelryBoxView_Previews: PreviewProvider {
    static var previews: some View {
        JewelryBoxView(viewModel: JewelryBoxViewModel(clientId: "", router: RouterPreview()))
            .environmentObject(Stylist.create())
    }
    
    struct RouterPreview: JewelryBoxRouter {
        func presentPurchaseSort(sortItems: [MaisonKit.SortItem], selectedSortValue: MaisonKit.SelectedSortValue?, onDone: @escaping (String?) -> Void) {}
    }
}
#endif
