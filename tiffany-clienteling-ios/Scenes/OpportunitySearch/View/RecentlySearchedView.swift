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
    let recentSearches: [Opportunity]
    let recentlySearchedHelpBodyText: String
}

struct OpportunityRecentlySearchedView: View {

    private enum Labels {
        static let clearButtonTitleRaw = "search.recently-searched.clearButton.title"
        static let clearButtonTitle = MKLocalizedString(clearButtonTitleRaw,
                                                        comment: "The title of the clear button in the recently searched view")
        static let recentlySearchedTitle = MKLocalizedString("opportunities.search.recently-searched.title",
                                                             comment: "The title in the recently searched view")
        static let recentlySearchedHelpTitleRaw = "search.recently-searched.help.title"
        static let recentlySearchedHelpTitle = MKLocalizedString(recentlySearchedHelpTitleRaw,
                                                                 comment: "The help text title in the recently searched view")
    }

    private let data: RecentlySearchedOpportunitiesData

    init(data: RecentlySearchedOpportunitiesData) {
        self.data = data
    }

    init(onRecentlySearchTapped: @escaping (String) -> Void,
         onClearTapped: @escaping () -> Void,
         recentSearches: [Opportunity],
         recentlySearchedHelpBodyText: String) {
        self.data = RecentlySearchedOpportunitiesData(onRecentlySearchTapped: onRecentlySearchTapped,
                                                      onClearTapped: onClearTapped,
                                                      recentSearches: recentSearches,
                                                      recentlySearchedHelpBodyText: recentlySearchedHelpBodyText)
    }

    var body: some View {
        MKList {
            if !self.data.recentSearches.isEmpty {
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
                ForEach(self.data.recentSearches) { opportunity in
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
           OpportunitySearchItemView(opportunity: opportunity)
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
    init(opportunity: Opportunity) {
        self.opportunity = opportunity
    }
    var body: some View {
//        OpportunityItemView(clientOpportunity: OpportunityDisplayable(from: self.opportunity))
//            .contentShape(Rectangle())
//            .frame(maxWidth: .infinity, alignment: .leading)
        OpportunityCard(opportunity: .init(from: self.opportunity)) { _ in }
    }
}
