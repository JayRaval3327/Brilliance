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
    
    private enum Labels {
        static let emptyAttributeItemsTitle = MKLocalizedString("opportunity.empty.title",
                                                                comment: "The title to show for empty attribute items in opportunity screen")
        static let emptyAttributeItemsSubtitle = MKLocalizedString("opportunity.empty.subtitle",
                                                                   comment: "The subtitle to show for empty attribute items in opportunity screen")
        static let opportunityEmptyButtonTitle = MKLocalizedString("opportunity.empty.button.title",
                                                                   comment: "The title of the button when the empty view is shown in a list")
    }
    
    init(viewModel: OpportunitiesViewModel) {
        self.viewModel = viewModel
    }
    
    var body: some View {
        mainView
    }
    
    var mainView: some View {
        ResultStateViewBuilder(result: self.viewModel.clientOpportunities)
            .setEmptyView {
                AuxiliaryView(viewModel: self.getEmptyAttributeItemsViewModel())
            }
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
            self.viewModel.getOpportunities()
        }
    }
    
    @ViewBuilder
    private func buildOpportunityItems(opportunity: ClientOpportunity) -> some View {
        Button(action: {
            self.viewModel.didTapOpportunity(opportunityID: opportunity.id)
        },
               label: {
            OpportunityItemView(title: opportunity.name, subTitle: opportunity.description ?? "N/A", amount: Double(opportunity.amount?.value ?? 0), tag: opportunity.type ?? "")
                .contentShape(Rectangle())
                .frame(maxWidth: .infinity, alignment: .leading)
                .styleAsListRow(includeDivider: true)
        }).frame(height: 90)
    }
    
    private func getEmptyAttributeItemsViewModel() -> AuxiliaryViewModel {
        return AuxiliaryViewModel.emptyDataModel(title: Labels.emptyAttributeItemsTitle,
                                                 subtitle: Labels.emptyAttributeItemsSubtitle,
                                                 buttonData: ButtonData(
                                                    label: Labels.opportunityEmptyButtonTitle,
                                                    icon: StylistIdentifier("icon-add"),
                                                    action: {
                                                        self.viewModel.presentNewOpportunityForm()
                                                    }))
    }
}
