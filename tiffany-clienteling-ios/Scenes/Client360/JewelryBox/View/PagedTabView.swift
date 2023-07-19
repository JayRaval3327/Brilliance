//
//  PagedTabView.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 11/06/2023.
//

import SwiftUI
import StylableSwiftUI

struct PagedTabView<Item, ItemContent: View>: View {
    
    private let items: [Item]
    private let height: CGFloat
    private let content: (Item) -> ItemContent
    
    @State private var selection: Int = 0

    init(items: [Item], tabViewHeight: CGFloat = 250, @ViewBuilder content: @escaping (Item) -> ItemContent) {
        self.items = items
        self.height = tabViewHeight
        self.content = content
    }
    
    var body: some View {
        VStack {
            TabView(selection: self.$selection) {
                ForEach(0..<items.count, id: \.self) { index in
                    self.content(items[index])
                }
            }
            .frame(height: self.height)
            .indexViewStyle(.page(backgroundDisplayMode: .never))
            .tabViewStyle(.page(indexDisplayMode: .never))
            if items.count > 1 {
                PageIndicatorView(total: items.count, currentIndex: self.$selection)
            }
        }
    }
}

#if DEBUG
struct PagedTabView_Preview: PreviewProvider {
    static var previews: some View {
        PagedTabView(items: ["Hello", "World!"]) { text in
            Text(text)
        }
        .frame(height: 250)
        .environmentObject(Stylist.create())
    }
}
#endif
