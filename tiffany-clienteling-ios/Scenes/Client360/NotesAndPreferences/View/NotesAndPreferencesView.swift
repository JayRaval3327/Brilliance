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
        mainView
            .onAppear {
                if PreviewManager.isRunningPreviews {
                    self.viewModel.fetchItems()
                }
            }
    }
    
    var mainView: some View {
        ResultStateViewBuilder(result: self.viewModel.notesAndPreferences)
            .buildContent { notesAndPreferences in
                VStack(spacing: 0) {
                    self.buildTabs(notesAndPreferences.tabs)
                    if let tab = self.viewModel.selectedTab {
                        self.buildTabView(tab: tab)
                    }
                    Spacer()
                }
            }
            .padding(.top)
    }
    
    @ViewBuilder
    private func buildTabView(tab: NotesAndPreferencesDisplayable.Tab) -> some View {
        MKList {
            ForEach(tab.sections) { section in
                SectionHeaderView(title: section.title) {
                    TertiaryButton(buttonData: ButtonData(label: "Add New",
                                                          icon: "icon-add",
                                                          action: {
                        self.viewModel.didTapCreateNew(recordTypeId: section.id)
                    }))
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .addStyledRowDivider(if: !section.title.isEmpty, dividerVariant: nil)
                .padding(.horizontal)
                if let subtitle = section.subtitle {
                    Text(subtitle)
                        .multilineTextAlignment(.leading)
                        .style("subtitle")
                        .padding()
                }
                self.buildRecords(section: section)
                    .padding(.horizontal)
            }
        }
    }
    
    private func buildRecords(section: NotesAndPreferencesDisplayable.Section) -> some View {
        ForEach(section.records) { record in
            Button {
                self.viewModel.didTapEditPreference(recordTypeId: section.id, preferenceId: record.id)
            } label: {
                self.buildRecordItemView(record: record)
            }
        }
    }
    
    private func buildRecordItemView(record: NotesAndPreferencesDisplayable.Record) -> some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(record.title)
                .style("subtitle")
            HStack {
                VStack(alignment: .leading) {
                    ForEach(record.values, id: \.self) { value in
                        Text(value)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                MaisonKitImage(source: .styledImage(identifier: "icon-right"))
                    .frame(width: 20, height: 20)
            }
            .style("title")
        }
        .padding(.bottom, 13)
        .styleAsInputRow(includeDivider: true)
        .padding(.top)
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
        VStack(spacing: 19) {
            StylableGroup(self.buildTabIdentifier(for: item.id)) {
                Text(item.title)
                    .style("title")
                    .padding(.horizontal)
                Divider(variant: nil)
            }
        }
    }
    
    private func buildTabIdentifier(for tabId: String) -> String {
        let isSelected = self.viewModel.isItemSelected(tabID: tabId)
        return StylistIdentifier.buildFullIdentifier(for: "button-tabs", variant: isSelected ? "selected" : nil)
    }
}


struct NotesAndPreferencesView_Previews: PreviewProvider {

    static var previews: some View {
        NotesAndPreferencesView(viewModel: NotesAndPreferencesViewModel(router: PreviewRouter(), clientId: ""))
        .environmentObject(Stylist.create())
    }

    struct PreviewRouter: NotesAndPreferencesRouter {
        func presentCreateNewEntry(recordTypeId: String) {}
        func presentEditNewEntry(recordTypeId: String, referenceId: String) {}
    }
}
