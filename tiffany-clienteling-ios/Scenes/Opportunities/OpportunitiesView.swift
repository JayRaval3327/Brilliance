// 
//  OpportunitiesView.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 01/06/2023.
//

import SwiftUI
import MaisonKit
import StylableSwiftUI

struct OpportunitiesView: View {
    
    @ObservedObject private var viewModel: OpportunitiesViewModel
    
    init(viewModel: OpportunitiesViewModel) {
        self.viewModel = viewModel
    }
    
    var body: some View {
        mainView
    }
    
    var mainView: some View {
        ResultStateViewBuilder(result: self.viewModel.clientOpportunities)
            .setLoadingView { displayable in
                self.buildOpportunityList(clientOpprtunities: displayable ?? .loading)
            }
            .buildContent(self.buildOpportunityList)
            .padding(.top)
    }
    
    private func buildOpportunityList(clientOpprtunities: ClientOpportunitiesDisplayable) -> some View {
        MKList {
            ForEach(clientOpprtunities.opportunities, id: \.id) { opportunity in
                self.buildOpportunityItems(opportunity: opportunity)
            }
        }.refreshable {
            await self.viewModel.fetchOpportunities()
        }
    }
    
    @ViewBuilder
    private func buildOpportunityItems(opportunity: ClientOpportunity) -> some View {
        Button(action: {
            self.viewModel.didTapOpportunity(opportunityId: opportunity.id)
        },
               label: {
            OpportunityItemView(title: opportunity.name, subTitle: opportunity.description ?? "N/A", amount: opportunity.amount ?? 0, tag: opportunity.type ?? "")
                .contentShape(Rectangle())
                .frame(maxWidth: .infinity, alignment: .leading)
                .styleAsListRow(includeDivider: true)
        }).frame(height: 90)
    }
}
