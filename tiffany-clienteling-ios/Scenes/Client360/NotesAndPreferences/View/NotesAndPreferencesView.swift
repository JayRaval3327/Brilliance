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

    private enum Labels {
        static let addNewPreferencesButtonText = MKLocalizedString("notes-and-preferences.sections.buttons.add-preference.title", comment: "The text of the button to add a new preferences")
    }

    @ObservedObject private var viewModel: NotesAndPreferencesViewModel

    init(viewModel: NotesAndPreferencesViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        mainView
    }
    
    var mainView: some View {
        ResultStateViewBuilder(result: self.viewModel.notesAndPreferences)
            .setLoadingView { displayable in
                self.buildLoadingContent(displayable ?? .loadingStateDisplayable)
            }
            .buildContent(self.buildContent)
            .padding(.top)
    }
    
    private func buildContent(notesAndPreferences: NotesAndPreferencesDisplayable) -> some View {
        VStack(spacing: 0) {
            self.buildTabs(notesAndPreferences.tabs)
            if let tab = self.viewModel.selectedTab {
                self.buildTabView(tab: tab)
            }
            Spacer()
        }
    }

    private func buildLoadingContent(_ displayable: NotesAndPreferencesDisplayable?) -> some View {
        VStack(spacing: 0) {
            self.buildTabs(displayable?.tabs ?? [])
            if let tab = displayable?.tabs.first {
                self.buildTabView(tab: tab)
            }
            Spacer()
        }
    }

    @ViewBuilder
    private func buildTabView(tab: NotesAndPreferencesDisplayable.Tab) -> some View {
        MKList {
            ForEach(tab.sections) { section in
                Group {
                    if let title = section.title {
                        SectionHeaderView(title: title) {
                            self.buildAddButton(section: section)
                        }
                        .addStyledRowDivider()
                    } else {
                        self.buildAddButton(section: section)
                            .padding()
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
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
        .refreshable {
            await self.viewModel.fetchItems()
        }
    }
    
    @ViewBuilder
    private func buildRecords(section: NotesAndPreferencesDisplayable.Section) -> some View {
        if section.records.isEmpty {
            AuxiliaryView(viewModel: self.viewModel.getEmptyPreferencesViewModel())
        } else {
            ForEach(section.records) { record in
                Button {
                    if record.isEditable {
                        self.viewModel.didTapEditPreference(recordTypeId: section.id, preferenceId: record.id)
                    }
                } label: {
                    self.buildRecordItemView(record: record)
                }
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
                        Text.title(value)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
            }
            .stackWithAccessory(if: true)
        }
        .padding(.bottom, 13)
        .styleAsInputRow(includeDivider: true)
        .padding(.top)
    }
    
    private func buildTabs(_ tabs: [NotesAndPreferencesDisplayable.Tab]) -> some View {
        ScrollableTabView(items: tabs, showDivider: true) { tab in
            self.buildViewForItem(tab)
        } onItemSelected: { tab in
            self.viewModel.didSelectTab(tab.id)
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
    
    @ViewBuilder
    private func buildAddButton(section: NotesAndPreferencesDisplayable.Section) -> some View {
        if section.isCreatable {
            Button(title: Labels.addNewPreferencesButtonText,
                   icon: .styledImage(identifier: "icon-add")) {
                self.viewModel.didTapCreateNew(recordTypeId: section.id)
            }.buttonStyle(.tertiary)
        }
    }
}

#if DEBUG
struct NotesAndPreferencesView_Previews: PreviewProvider {

    static var previews: some View {
        NotesAndPreferencesView(viewModel: NotesAndPreferencesViewModel(router: PreviewRouter(), clientId: ""))
        .environmentObject(Stylist.create())
    }

    struct PreviewRouter: NotesAndPreferencesRouter {
        func presentCreateNewEntry(recordTypeId: String, clientID: String, onDone: @escaping (Bool) -> Void) {}
        func presentEditNewEntry(recordTypeID: String, clientID: String, preferenceID: String, onDone: @escaping (Bool) -> Void, onDelete: @escaping () -> Void) {}
    }
}
#endif
