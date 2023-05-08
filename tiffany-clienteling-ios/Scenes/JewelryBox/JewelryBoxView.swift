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

struct JewelryBoxView: View {

    @ObservedObject private var viewModel: JewelryBoxViewModel
    
    @State private var selection: Int = 0
    
    init(viewModel: JewelryBoxViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        self.buildMainView()
    }
    
    @ViewBuilder
    private func buildMainView() -> some View {
        VStack {
            self.buildStatsView()
            self.buildPurchaseList()
            Spacer()
        }
    }
    
    @ViewBuilder
    private func buildPurchaseList() -> some View {
        VStack {
            SearchToolbarView(title: "14 Products") {
                HStack {
                    Button {
                        
                    } label: {
                        MaisonKitImage(source: .styledImage(identifier: "icon-sort"))
                            .frame(width: 20, height: 20)
                        Text("Sort")
                    }
                    .buttonStyle(.plain)
                    Button {
                        
                    } label: {
                        MaisonKitImage(source: .styledImage(identifier: "icon-filters"))
                            .frame(width: 20, height: 20)
                        Text("Filter")
                    }
                    .buttonStyle(.plain)
                }
            }
            MKList {
                ForEach(0..<10) { index in
                    Text("Product")
                        .frame(height: 50)
                        .padding()
                }
            }
        }
        .padding()
    }
    
    @ViewBuilder
    private func buildStatsView() -> some View {
        VStack {
            TabView(selection: self.$selection) {
                ForEach(0 ..< 3, id: \.self) { index in
                    self.buildCard()
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            
            .frame(height: 250)
            PageIndicatorView(total: 3, currentIndex: self.$selection)
//            CircularProgressView(
//                style: .multiValue([
//                    .init(value: 123, color: .yellow),
//                    .init(value: 13, color: .red),
//                    .init(value: 13, color: .green),
//                    .init(value: 123, color: .blue)
//                ]),
//                data: CircularProgressView.Data(lineWidth: 10))
//            .frame(width: 100)
            
        
        }
    }
    
    private func buildCard() -> some View {
        StylableGroup("block-stat") {
            VStack {
                
                //                    CircularProgressStat(data: .init(title: "Purchases", value: "12", subtitle: "items purchased", categories: [
                //                        .init(value: 47, color: .blue.opacity(0.5), title: "Necklaces", subtitle: "47"),
                //                        .init(value: 47, color: .red, title: "Necklaces", subtitle: "47"),
                //                        .init(value: 47, color: .green, title: "Necklaces", subtitle: "47"),
                //                        .init(value: 47, color: .orange, title: "Necklaces", subtitle: "47")
                //                    ]))
                //.makeBody()
                GaugeView(data: GaugeView.Data(title: "",
                                               value: "12",
                                               subtitle: "Items Purchased",
                                               categories: [
                                                .init(value: 47, color: .orange, title: "Rings", subtitle: "47%"),
                                                .init(value: 21, color: .blue, title: "Rings", subtitle: "21%")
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
    static var previews: some View {
        JewelryBoxView(viewModel: .init())
            .environmentObject(Stylist.create())
    }
}
struct SearchToolbarView<TitleView: View, UtilityViews: View>: View {

    private let titleView: AnyView
    private let utilityViews: UtilityViews?

    init(titleView: () -> TitleView, utilityViews: () -> UtilityViews) {
        self.titleView = titleView().eraseToAnyView()
        self.utilityViews = utilityViews()
    }

    var body: some View {
        StylableGroup("toolbar[search]") {
            HStack(spacing: 0) {
                self.titleView
                Spacer()
                if let utilityViews = self.utilityViews {
                    utilityViews
                }
            }
            .padding(.horizontal)
            .frame(minHeight: 52)
            .style("background")
        }
    }
}

extension SearchToolbarView where TitleView == Text {
    init(title: String, showSpinner: Bool = false, utilityViews: () -> UtilityViews) {
        self.titleView = {
            Group {
                if showSpinner {
                    LoadingView().frame(width: 20, height: 20)
                        .padding(.trailing, 5)
                }
                Text(verbatim: title).style("title")
            }
            .eraseToAnyView()
        }()
        self.utilityViews = utilityViews()
    }
}

extension View {
    func eraseToAnyView() -> AnyView {
        if let anySelf = self as? AnyView {
            return anySelf
        }
        return AnyView(self)
    }
}
