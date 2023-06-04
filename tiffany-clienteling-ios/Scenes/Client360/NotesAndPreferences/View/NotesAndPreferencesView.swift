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

struct NotesAndPreferencesView: View {

    @ObservedObject private var viewModel: NotesAndPreferencesViewModel

    init(viewModel: NotesAndPreferencesViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        VStack {
            ResultStateViewBuilder(result: self.viewModel.notesAndPreferences)
                .buildContent { notesAndPreferences in
                    self.buildTabs(notesAndPreferences.tabs)
                    if let tab = self.viewModel.getSelectedTab() {
                        self.buildTabView(tab: tab)
                    }
                }
                .padding(.top)
            Spacer()
        }
        .onAppear {
            self.viewModel.fetchItems()
        }
    }
    
    @ViewBuilder
    private func buildTabView(tab: NotesAndPreferencesDisplayable.Tab) -> some View {
        VStack {
            ForEach(tab.section) { section in
                TertiaryButton(buttonData: ButtonData(label: "Add New",
                                                      icon: "icon-add",
                                                      action: {
                    self.viewModel.didTapCreateNew(recordTypeId: section.id)
                }))
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)
            }
        }
    }
    
    private func buildTabs(_ tabs: [NotesAndPreferencesDisplayable.Tab]) -> some View {
        ScrollableTabView(items: tabs, showDivider: true) { tab in
            self.buildViewForItem(tab)
        } onItemSelected: { tab in
            withAnimation {
                self.viewModel.didSelectTab(tab.id)
            }
        }
    }
    
    @ViewBuilder
    private func buildViewForItem(_ item: NotesAndPreferencesDisplayable.Tab) -> some View {
        let isSelected = self.viewModel.isItemSelected(tabID: item.id)
        VStack(spacing: 19) {
            StylableGroup(StylistIdentifier.buildFullIdentifier(for: "button-tabs", variant: isSelected ? "selected" : nil)) {
                Text(item.title)
                    .style("title")
                    .padding(.horizontal)
                Divider(variant: nil)
            }
            .animation(.easeInOut, value: item.id)
        }
    }
}


struct NotesAndPreferencesView_Previews: PreviewProvider {

    static var previews: some View {
        NotesAndPreferencesView(viewModel:NotesAndPreferencesViewModel(router: PreviewRouter(), clientId: ""))
        .environmentObject(Stylist.create())
    }

    struct PreviewRouter: NotesAndPreferencesRouter {
        func presentCreateNewEntry(recordTypeId: String) {}
        func presentEditNewEntry(recordTypeId: String, referenceId: String) {}
    }
}
