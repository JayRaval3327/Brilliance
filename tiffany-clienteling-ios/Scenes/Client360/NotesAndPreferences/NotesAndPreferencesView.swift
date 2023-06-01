// 
//  NotesAndPreferencesView.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 29/05/2023.
//

import SwiftUI
import MaisonKitUI
import StylableSwiftUI
import MaisonKit

struct NotesAndPreferencesTabItem: Identifiable {
    let id: String
    let title: String
}

struct NotesAndPreferencesView: View {

    @ObservedObject private var viewModel: NotesAndPreferencesViewModel

    init(viewModel: NotesAndPreferencesViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        ScrollableTabView(items: self.viewModel.items,
                          viewForItem: self.buildViewForItem,
                          onItemSelected: self.viewModel.didSelectItem)
        Spacer()
    }
    
    @ViewBuilder
    private func buildViewForItem(item: NotesAndPreferencesTabItem) -> some View {
        Text(item.title)
    }
}

struct ScrollableTabView<Item: Identifiable, Content: View>: View {
    private let items: [Item]
    private let showIndicators: Bool
    @ViewBuilder private let viewForItem: (Item) -> Content
    private let onItemSelected: (Item) -> Void
    
    init(items: [Item],
         showIndicators: Bool = false,
         viewForItem: @escaping (Item) -> Content,
         onItemSelected: @escaping (Item) -> Void) {
        self.items = items
        self.showIndicators = showIndicators
        self.viewForItem = viewForItem
        self.onItemSelected = onItemSelected
    }
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: self.showIndicators) {
            StylableGroup("button_tabs") {
                HStack {
                    ForEach(self.items) { item in
                        Button {
                            self.onItemSelected(item)
                        } label: {
                            self.viewForItem(item)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        }
    }
}
