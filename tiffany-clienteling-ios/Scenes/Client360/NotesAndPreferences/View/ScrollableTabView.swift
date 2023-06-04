//
//  ScrollableTabView.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 04/06/2023.
//

import SwiftUI
import StylableSwiftUI
import MaisonKitUI

struct ScrollableTabView<Item: Identifiable, Content: View>: View {
    private let items: [Item]
    private let showIndicators: Bool
    @ViewBuilder private let viewForItem: (Item) -> Content
    private let onItemSelected: (Item) -> Void
    private let showDivider: Bool
    
    init(items: [Item],
         showIndicators: Bool = false,
         showDivider: Bool = false,
         viewForItem: @escaping (Item) -> Content,
         onItemSelected: @escaping (Item) -> Void) {
        self.items = items
        self.showIndicators = showIndicators
        self.showDivider = showDivider
        self.viewForItem = viewForItem
        self.onItemSelected = onItemSelected
    }
    
    var body: some View {
        VStack {
            ScrollView(.horizontal, showsIndicators: self.showIndicators) {
                HStack(spacing: 0) {
                    ForEach(self.items) { item in
                        Button {
                            self.onItemSelected(item)
                        } label: {
                            self.viewForItem(item)
                        }
                        .frame(maxWidth: .infinity)
                        .buttonStyle(.plain)
                    }
                    
                }
                
            }
        }
        .background {
            VStack(spacing: 0) {
                Spacer()
                Divider(variant: nil)
            }
        }
    }
}
