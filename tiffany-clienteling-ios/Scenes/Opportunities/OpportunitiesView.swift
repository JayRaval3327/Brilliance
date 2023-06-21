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
        //        TertiaryButton(buttonData: ButtonData(label: "Add New",
        //                                              icon: "icon-add",
        //                                              action: {
        //        }))
        MKList {
            ResultStateViewBuilder(result: viewModel.clientOpportunities)
                .buildContent { displayable in
                    self.buildOpportunityList(opportunities: displayable.opportunities)
                }
        }
    }
    
    @ViewBuilder
    private func buildOpportunityList(opportunities: [Opportunity]) -> some View {
        ForEach(opportunities) { opportunity in
            self.buildOpportunityItems(opportunity: opportunity)
        }
        .padding()
    }
    
    @ViewBuilder
    private func buildOpportunityItems(opportunity: Opportunity) -> some View {
        Button(action: {
            self.viewModel.didTapOpportunity(opportunityId: opportunity.id)
        },
               label: {
            OpportunityItemView(title: opportunity.title, subTitle: opportunity.description, amount: opportunity.amount, tag: opportunity.tag)
                .contentShape(Rectangle())
                .styleAsListRow(includeDivider: true)
        }).frame(height: 55)
    }
}
