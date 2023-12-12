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
        static let retryButtonTitle = MKLocalizedString("general.error.button.retry.title",
                                                        comment: "The default retry button title")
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
                self.buildOpportunityList(opportunities: displayable ?? .loading)
            }
            .setErroredAction(ButtonData(label: Labels.retryButtonTitle, action: self.viewModel.getOpportunities))
            .buildContent(self.buildOpportunityList)
            .padding(.top)
    }
    
    private func buildOpportunityList(opportunities: [OpportunityDisplayable]) -> some View {
        MKList {
            ForEach(opportunities, content: self.buildOpportunityItem)
        }
        .refreshable {
            self.viewModel.getOpportunities()
        }
    }
    
    @ViewBuilder
    private func buildOpportunityItem(opportunity: OpportunityDisplayable) -> some View {
        Button(action: {
            self.viewModel.didTapOpportunity(opportunityID: opportunity.id)
        },
               label: {
            OpportunityItemView(clientOpportunity: opportunity)
            .contentShape(Rectangle())
            .frame(maxWidth: .infinity, alignment: .leading)
        })
        .contextMenu(actions: opportunity.quickActions) { actionType in
            self.viewModel.didSelectContextMenuItem(action: actionType)
        }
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
