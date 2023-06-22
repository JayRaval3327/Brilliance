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
            await self.viewModel.fetchData()
        }
        .refreshable {
            await self.viewModel.fetchData()
        }
    }
    
    @ViewBuilder
    private func buildPurchaseList() -> some View {
        ResultStateViewBuilder(result: self.viewModel.purchases)
//            .setWaitingView {
//                LazyVGrid(columns: [GridItem(), GridItem()]) {
//                    ForEach(0..<10) { index in
//                        self.buildPurchaseCard(source: .styledImage(identifier: "logo"))
//                            .redacted(reason: .placeholder)
//                            .frame(height: 175)
//                    }
//                }
//                .padding()
//            }
            .buildContent { purchases in
                VStack {
                    self.buildToolbar()
//                    FiltersView(filters: purchases.filters,
//                                didTapFilter: self.viewModel.didTapFilter,
//                                selectedFilters: self.$viewModel.selectedFilters)
                    self.buildImageGrid(from: purchases.purchases)
                }
            }
    }

    @ViewBuilder
    private func buildImageGrid(from purchases: [JewelryBoxDisplayable.Purchase]) -> some View {
        let columns = [GridItem(), GridItem()]
        LazyVGrid(columns: columns) {
            ForEach(purchases) {
                self.buildPurchaseCard(purchase: $0)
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
    private func buildPurchaseCard(purchase: JewelryBoxDisplayable.Purchase) -> some View {
        StylableGroup("box-purchase-thumbnail") {
            VStack(alignment: .leading) {
                if let source = purchase.productImage {
                    MaisonKitImage(source: source)
                        .frame(height: 175)
                        .asImageBackground()
                }
                if let description = purchase.productDescription {
                    Text(description)
                        .style("title")
                }
            }
        }
    }
    
    @ViewBuilder
    private func buildStatsView() -> some View {
        ResultStateViewBuilder(result: viewModel.stats)
            .buildContent { breakdown in
                StylableGroup("jewelry-box") {
                    PagedTabView(items: breakdown.cards) { card in
                        switch card {
                        case .graph(let graph):
                            self.buildGraphCard(graph)
                        case .list(let list):
                            self.buildListCard(list)
                        case .custom(let custom):
                            custom.content()
                                .eraseToAnyView()
                        }
                    }
                }
            }
    }
    
    private func buildListCard(_ data: JewelryBoxBreakdonDisplayable.ListCard) -> some View {
        VStack(alignment: .leading, spacing: 3) {
            ListStatView(title: data.title,
                         items: data.items)
        }.wrappedInStatView(variant: nil)
            .padding()

    }
    
    private func buildGraphCard(_ graph: JewelryBoxBreakdonDisplayable.GraphCard) -> some View {
        StylableGroup("block-stat") {
            let categories = graph.items.map {
                GaugeView.Value(value: $0.value,
                                color: $0.color,
                                title: $0.title,
                                subtitle: $0.subtitle ?? "")
            }
            GaugeView(data: GaugeView.Data(title: graph.title,
                                           value: nil,
                                           subtitle: graph.subtitle ?? "",
                                           categories: categories),
                      lineWidth: 10,
                      bottomPadding: 20)
        }
        .padding()
    }
}


#if DEBUG
struct JewelryBoxView_Preview: PreviewProvider {
    static var previews: some View {
        JewelryBoxView(viewModel: JewelryBoxViewModel(clientNumber: "", router: PreviewRouter()))
            .environmentObject(Stylist.create())
    }
    
    struct PreviewRouter: JewelryBoxRouter {
        func presentPurchaseSort(sortItems: [SortItem], selectedSortValue: SelectedSortValue?, onDone: @escaping (String?) -> Void) {}
    }
}
#endif
