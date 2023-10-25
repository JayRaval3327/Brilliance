//
//  JewelryBoxView.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 04/05/2023.
//

import SwiftUI
import MaisonKit
import StylableSwiftUI
import Biodag
import Combine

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
        static let filterButtonTitle = MKLocalizedStringEnglishFallBack("jewelry-box.toolbar.filter.title",
                                                                        comment: "The text to show on the sort button in jewelry box")
        static let toolbarTitle = MKLocalizedStringEnglishFallBack("jewelry-box.toolbar.title",
                                                                   comment: "The title of the jewelry box toolbar")
        static let emptyPurchasesTitle = MKLocalizedStringEnglishFallBack("jewelry-box.empty-purchases.title",
                                                                          comment: "The title to show when the purchases are empty")
        static let emptyStatsTitle = MKLocalizedStringEnglishFallBack("jewelry-box.empty-stats.title",
                                                                      comment: "The title to show when the stats are empty")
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
        .refreshable {
            await self.viewModel.fetchData()
        }
        .onDisappear(perform: self.viewModel.onDisappear)
    }
    
    @ViewBuilder
    private func buildPurchaseList() -> some View {
        ResultStateViewBuilder(result: self.viewModel.purchases)
            .setEmptyView {
                AuxiliaryView(viewModel: .emptyDataModel(title: Labels.emptyPurchasesTitle))
            }
            .setLoadingView { loadingState in
                self.buildOrdersView(jewelryBox: loadingState ?? JewelryBoxDisplayable.loadingStateOrders)
            }
            .buildContent(self.buildOrdersView)
    }

    @ViewBuilder
    private func buildOrdersView(jewelryBox: JewelryBoxDisplayable) -> some View {
        VStack {
            self.buildToolbar()
            let columns = [GridItem(), GridItem()]
            LazyVGrid(columns: columns) {
                ForEach(jewelryBox.orders) { order in
                    Button {
                        self.viewModel.didTapOrder(order: order)
                    } label: {
                        self.buildPurchaseCard(purchase: order)
                    }
                }
            }
            .padding(.horizontal)
        }
    }
    
    @ViewBuilder
    private func buildToolbar() -> some View {
        HStack {
            StylableGroup("heading") {
                Text(Labels.toolbarTitle)
                    .style("title")
            }
            .frame(maxWidth: .infinity, alignment: .leading)
//            if self.viewModel.isSortEnabled {
//                Button(action: self.viewModel.openSortScreen) {
//                    MaisonKitImage(source: .styledImage(identifier: "icon-sort"))
//                        .frame(width: 20, height: 20)
//                    Text(Labels.sortTitle)
//                }
//                .buttonStyle(.plain)
//                .style("button-toolbar/title")
//            }
            
            Button(action: self.viewModel.openFilterScreen) {
                MaisonKitImage(source: .styledImage(identifier: "icon-filters"))
                    .frame(width: 20, height: 20)
                Text("Filter")
            }
            .buttonStyle(.plain)
            .style("button-toolbar/title")
        }
        .padding(.horizontal)
    }
    
    @ViewBuilder
    private func buildPurchaseCard(purchase: JewelryBoxDisplayable.Order) -> some View {
        StylableGroup("box-purchase-thumbnail") {
            VStack(alignment: .leading) {
                if let source = purchase.productImage {
                    MaisonKitImage(source: source)
                        .frame(height: 175)
                        .asImageBackground()
                }
                if let title = purchase.title {
                    Text(title)
                        .style("title")
                }
            }.frame(maxHeight: .infinity, alignment: .top)
        }
    }
    
    @ViewBuilder
    private func buildStatsView() -> some View {
        ResultStateViewBuilder(result: viewModel.stats)
            .setEmptyView {
                AuxiliaryView(viewModel: .emptyDataModel(title: Labels.emptyStatsTitle))
            }
            .setLoadingView { breakdown in
                self.buildStatsCards(breakdown: breakdown!)
            }
            .buildContent(self.buildStatsCards)
    }
    
    private func buildStatsCards(breakdown: SpendingBreakdownDisplayable) -> some View {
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
    
    private func buildListCard(_ data: SpendingBreakdownDisplayable.ListCard) -> some View {
        VStack(alignment: .leading, spacing: 3) {
            ListStatView(title: data.title,
                         items: data.items)
        }.wrappedInStatView(variant: nil)
            .padding()

    }
    
    private func buildGraphCard(_ graph: SpendingBreakdownDisplayable.GraphCard) -> some View {
        StylableGroup("block-stat") {
            let categories = graph.items.map {
                GaugeView.Value(value: $0.value,
                                color: $0.color,
                                title: $0.title,
                                subtitle: $0.subtitle ?? "")
            }
            GaugeView(data: GaugeView.Data(title: "",
                                           value: nil,
                                           subtitle: graph.title,
                                           categories: categories),
                      lineWidth: 10,
                      bottomPadding: 20)
        }
        .padding()
    }
}

//#if DEBUG
//struct JewelryBoxView_Preview: PreviewProvider {
//    static var previews: some View {
//       Preview()
//    }
//
//    struct Preview: View {
//        var viewModel = JewelryBoxViewModel(clientID: "", router: PreviewRouter())
//        var body: some View {
//            JewelryBoxView(viewModel: viewModel)
//                .environmentObject(Stylist.create())
////                .inject {
////                    Module { MockJewelryBoxAdapter() as JewelryBoxAdapter }
////                }
//                .task {
//                    await viewModel.fetchData()
//                }
//        }
//    }
//
//    struct PreviewRouter: JewelryBoxRouter {
//        func presentOrderDetails(orderID: String) {}
//        func presentPurchaseSort(sortItems: [SortItem], selectedSortValue: SelectedSortValue?, onDone: @escaping (String?) -> Void) {}
//        func presentJewelryFilter() {}
//    }
//
//    struct MockJewelryBoxAdapter: JewelryBoxAdapter {
//        func getFilterForm() -> MaisonKit.GenericForm.Page<MaisonKit.AnyFormData> {
//            <#code#>
//        }
//
//        func getAllPurchasesForClient(filters: [JewelryBoxDisplayable.Filter],
//                                      sort: MaisonKit.SortItem?,
//                                      clientID: String) async throws -> JewelryBoxDisplayable {
//            return JewelryBoxDisplayable.loadingStateOrders
//        }
//
//        func getStatsForClient(clientID: String) async throws -> SpendingBreakdownDisplayable { .loadingStateDisplayable }
//    }
//}
//#endif

extension AuxiliaryViewModel {
    /// A static function to create `AuxiliaryViewModel` that handle empty data
    /// - Parameters:
    ///   - title: The empty data title
    ///   - buttonData: An optional button next to the message
    /// - Returns: an `AuxiliaryViewModel` pre-configured to show for empty results.
    static func emptyDataModel(title: String, buttonData: ButtonData? = nil) -> AuxiliaryViewModel {
        self.init(imageSource: .styledImage(identifier: "icon-lrg-fail-results"), title: title, buttonData: buttonData)
    }
}
