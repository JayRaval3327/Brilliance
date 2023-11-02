//
//  ListStatView.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 11/06/2023.
//

import SwiftUI
// import MaisonKitUI
import StylableSwiftUI
import MaisonKit

struct ListStatView: View {
    
    struct StatItem: Identifiable {
        let id: UUID = UUID()
        let title: String
        let icon: ImageSource
    }
    
    private let title: String
    private let items: [SelectionListItem]
  
    init(title: String, items: [SelectionListItem]) {
        self.title = title
        self.items = items
    }
    
    private enum Constants {
        static let spacing: CGFloat = 8
    }
    
    var body: some View {
        VStack {
            TitleStatView(text: self.title)
                .frame(maxWidth: .infinity, alignment: .leading)
            VStack(spacing: Constants.spacing) {
                ForEach(self.items, id: \.id) { item in
                    StylableGroup("stat-item") {
                        HStack(spacing: Constants.spacing) {
                            self.buildHeroView(item: item)
                            SubtitleStatView(text: item.title)
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                    }
                }
            }
        }
        .padding()
    }
    
    @ViewBuilder
    private func buildHeroView(item: SelectionListItem) -> some View {
        if let image = item.image {
            self.buildHeroViewForKnownContent(MaisonKitImage(source: image))
        }
        if let color = item.color {
            self.buildHeroViewForKnownContent(Rectangle().foregroundColor(color))
        }
        if let viewBuilder = item.tag {
            viewBuilder
                .eraseToAnyView()
        }
    }
    
    @ViewBuilder
    private func buildHeroViewForKnownContent<V: View>(_ content: V) -> some View {
        content
            .style("background")
            .frame(width: 16, height: 16)
            .overlay(Rectangle().foregroundColor(.clear).style("overlay"))
            .clipShape(Circle())
    }

}

struct ListStatView_Preview: PreviewProvider {
    static var previews: some View {
        StylableGroup("block-stat") {
            ListStatView(title: "Country Shopped", items: [
                .init(id: UUID().uuidString, title: "US", color: .blue),
                .init(id: UUID().uuidString, title: "US", color: .red),
                .init(id: UUID().uuidString, title: "US", image: .url(URL(string: "https://raw.githubusercontent.com/stevenrskelton/flag-icon/master/svg/country-4x3/us.svg.png")!))
            ])
        }
        .environmentObject(Stylist.create())

    }
}
