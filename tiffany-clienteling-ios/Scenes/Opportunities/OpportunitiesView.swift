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
        MKList {
            Spacer().frame(height: 10)
            ResultStateViewBuilder(result: viewModel.clientOpportunities)
                .buildContent { displayable in
                    self.buildOpportunityList(opportunities: displayable.opportunities)
                }
        }
    }
    
    @ViewBuilder
    private func buildOpportunityList(opportunities: [ClientOpportunity]) -> some View {
        ForEach(opportunities, id: \.id) { opportunity in
            self.buildOpportunityItems(opportunity: opportunity)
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
