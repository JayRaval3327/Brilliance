//
//  ListStatView.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 11/06/2023.
//

import SwiftUI
import MaisonKitUI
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
                            if let content = item.content {
                                self.buildHeroView(itemContent: content)
                            }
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
    private func buildHeroView(itemContent: SelectionListItem.Content) -> some View {
        switch itemContent {
        case .image(let source):
            self.buildHeroViewForKnownContent(MaisonKitImage(source: source))
        case .color(let color):
            self.buildHeroViewForKnownContent(Rectangle().foregroundColor(color))
        case .custom(let viewBuilder):
            viewBuilder.makeBody()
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
                .init(id: UUID().uuidString, title: "US", content: .color(.blue)),
                .init(id: UUID().uuidString, title: "US", content: .color(.red))
            ])
        }
        .environmentObject(Stylist.create())

    }
}


