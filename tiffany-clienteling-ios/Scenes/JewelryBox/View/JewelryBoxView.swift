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

final class PreviewManager {
    static var isRunningPreviews: Bool {
        ProcessInfo.processInfo.environment["XCODE_RUNNING_FOR_PREVIEWS"] == "1"
    }
}

struct JewelryBoxView: View {
    @ObservedObject private var viewModel: JewelryBoxViewModel
    @State private var selection: Int = 0
    
    private enum Labels {
        static let sortTitle = "Sort"
    }
    
    init(viewModel: JewelryBoxViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        self.buildFoundContent(purchases: .preview)
    }
    
    private func buildFoundContent(purchases: JewelryBoxDisplayable) -> some View {
        MKList {
            VStack {
                self.buildStatsView()
                self.buildPurchaseList(purchases: purchases)
                Spacer()
            }
        }
    }
    
    @ViewBuilder
    private func buildPurchaseList(purchases: JewelryBoxDisplayable) -> some View {
        VStack {
            SearchToolbarView(title: "Client Purchases") {
                HStack {
                    Button(action: self.viewModel.openSortScreen) {
                        MaisonKitImage(source: .styledImage(identifier: "icon-sort"))
                            .frame(width: 20, height: 20)
                        Text(Labels.sortTitle)
                    }
                    .buttonStyle(.plain)
                }
            }
//            self.buildFilters(filters: purchases.filters)
            FiltersView(filters: purchases.filters,
                        didTapFilter: self.viewModel.didTapFilter,
                        selectedFilters: self.$viewModel.selectedFilters)
            let columns = [GridItem(), GridItem()]
            LazyVGrid(columns: columns) {
                ForEach(0..<10) { index in
                    self.buildPurchaseCard()
                }
            }
            .padding()
            
        }
    }
    
    @ViewBuilder
    private func buildPurchaseCard() -> some View {
        VStack(alignment: .leading) {
            MaisonKitImage(source: .url(URL(string: "https://placekitten.com/200/200")!))
            Text("Lynn Pendant")
                .style("title")
        }
    }
    
    @ViewBuilder
    private func buildStatsView() -> some View {
        VStack(spacing: 0) {
            TabView(selection: self.$selection) {
                ForEach(0 ..< 3, id: \.self) { index in
                    self.buildCard()
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .frame(height: 232)
            PageIndicatorView(total: 3, currentIndex: self.$selection)
        }
    }
    
    private func buildCard() -> some View {
        StylableGroup("block-stat") {
            VStack {
                GaugeView(data: GaugeView.Data(title: "",
                                               value: "12",
                                               subtitle: "Items Purchased",
                                               categories: [
                                                .init(value: 47, color: .orange, title: "Rings", subtitle: "47%"),
                                                .init(value: 21, color: .blue, title: "Necklaces", subtitle: "21%"),
                                                .init(value: 21, color: .green, title: "asdasd", subtitle: "21%")
                                               ]),
                          lineWidth: 20)
            }
            .padding()
        }
    }
    
    private func buildMultiValueBar() -> some View {
        let data = MultiValueBarStat(
            data: .init(
                title: "Purchases",
                value: "25.170$",
                subtitle: "in 6 categories",
                categoriesSection: .init(
                    numberOfColumns: 2,
                    items: [
                        .init(value: 33, color: .blue, title: "Rings", subtitle: "33%"),
                        .init(value: 29, color: .green, title: "Bracelets", subtitle: "33%"),
                        .init(value: 15, color: .yellow, title: "Earrings", subtitle: "33%")
                        
                    ]
                )
            )
        )
        return data.makeBody()
    }
}

struct JewelryBoxView_Previews: PreviewProvider {
    static var stylist = Stylist.create()
    static var previews: some View {
        let factory = SceneFactory(stylist: self.stylist,
                                   styleContainer: .create(with: self.stylist),
                                   registry: .init())
        let router = DefaultJewelryBoxRouter(controller: JewelryBoxViewController(),
                                             factory: factory)
        JewelryBoxView(viewModel: JewelryBoxViewModel(clientId: "", router: router))
            .environmentObject(Stylist.create())
    }
}
