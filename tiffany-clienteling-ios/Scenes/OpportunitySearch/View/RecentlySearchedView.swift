//
//  RecentlySearchedView.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 05/12/2023.
//

import SwiftUI
import StylableSwiftUI
import MaisonKitUI
import MaisonKit

struct RecentlySearchedOpportunitiesData {
    let onRecentlySearchTapped: (String) -> Void
    let onClearTapped: () -> Void
    let perormActionType: (ActionType) -> Void
    let recentlySearchedHelpBodyText: String
}

struct OpportunityRecentlySearchedView: View {

    private enum Labels {
        static let clearButtonTitleRaw = "search.recently-searched.clearButton.title"
        static let clearButtonTitle = MKLocalizedStringEnglishFallBack(clearButtonTitleRaw,
                                                        comment: "The title of the clear button in the recently searched view")
        static let recentlySearchedTitle = MKLocalizedStringEnglishFallBack("opportunities.search.recently-searched.title",
                                                             comment: "The title in the recently searched view")
        static let recentlySearchedHelpTitleRaw = "search.recently-searched.help.title"
        static let recentlySearchedHelpTitle = MKLocalizedStringEnglishFallBack(recentlySearchedHelpTitleRaw,
                                                                 comment: "The help text title in the recently searched view")
    }

    private let data: RecentlySearchedOpportunitiesData
    @FetchRequest<Opportunity>(sortDescriptors: [NSSortDescriptor(keyPath: \Opportunity.dateAdded, ascending: false)],
                               animation: .easeInOut)
    private var recentSearches

    init(data: RecentlySearchedOpportunitiesData) {
        self.data = data
    }

    init(onRecentlySearchTapped: @escaping (String) -> Void,
         onClearTapped: @escaping () -> Void,
         performActionType: @escaping (ActionType) -> Void,
         recentlySearchedHelpBodyText: String) {
        self.data = RecentlySearchedOpportunitiesData(onRecentlySearchTapped: onRecentlySearchTapped,
                                                      onClearTapped: onClearTapped,
                                                      perormActionType: performActionType,
                                                      recentlySearchedHelpBodyText: recentlySearchedHelpBodyText)
    }

    var body: some View {
        MKList {
            if !self.recentSearches.isEmpty {
                self.buildRecentSearches()
            }
            self.buildSearchInitial()
        }
    }

    private func buildRecentSearches() -> some View {
        StylableGroup("list") {
            VStack(alignment: .leading, spacing: 0) {
                self.buildRecentListHeader()
                    .addStyledRowDivider()
                    .padding(.horizontal)
                ForEach(self.recentSearches) { opportunity in
                    self.buildOpportunityItem(opportunity: opportunity)
                }
            }
            .padding(.bottom, 20)
            .style("background")
        }
    }

    @ViewBuilder
    private func buildRecentListHeader() -> some View {
        SectionHeaderView(title: Labels.recentlySearchedTitle, utilityViews: {
            TertiaryButton(buttonData: ButtonData(label: Labels.clearButtonTitle,
                                                  icon: "icon-close",
                                                  action: self.data.onClearTapped))
            .accessibility(identifier: "clear")
        })
        .padding(.top, 5)
    }

    @ViewBuilder
    private func buildOpportunityItem(opportunity: Opportunity) -> some View {
        Button {
            self.data.onRecentlySearchTapped(opportunity.id)
        } label: {
            OpportunitySearchItemView(opportunity: opportunity,
                                      onActionTapped: self.data.perormActionType)
        }
    }
    
    @ViewBuilder
    private func buildSearchInitial() -> some View {
        Note(title: Labels.recentlySearchedHelpTitle,
             subtitle: self.data.recentlySearchedHelpBodyText)
        .padding(.horizontal)
    }
}

private struct OpportunitySearchItemView: View {
    @ObservedObject private var opportunity: Opportunity
    private let onActionTapped: (ActionType) -> Void
    init(opportunity: Opportunity, onActionTapped: @escaping (ActionType) -> Void) {
        self.opportunity = opportunity
        self.onActionTapped = onActionTapped
    }
    var body: some View {
        OpportunityCard(opportunity: OpportunityDisplayable(from: self.opportunity), onActionTapped: self.onActionTapped)
    }
}
