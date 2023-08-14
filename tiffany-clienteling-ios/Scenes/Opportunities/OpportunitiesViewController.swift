// 
//  OpportunitiesViewController.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 01/06/2023.
//

import UIKit
import MaisonKit
import StylableSwiftUI

final class OpportunitiesViewController: StylableViewController<OpportunitiesView> {

    private enum Labels {
        static let title = MKLocalizedString("opportunities.title",
                                             comment: "The title of the opportunities navigation title")
        static let myOpportunityTitle = MKLocalizedString("my.opportunities.heading.title", comment: "The title for the my opportunity heading")
    }
    
    var viewModel: OpportunitiesViewModel! {
        didSet {
            self.childView = OpportunitiesView(viewModel: viewModel)
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = viewModel.isLoadMyOpportunity ? Labels.myOpportunityTitle : Labels.title
        if !viewModel.isLoadMyOpportunity {
            self.setRightBarButtonItem(NavigationButton(title: .image(.styledImage(identifier: "icon-add")), action: { [weak self] in
                self?.viewModel.presentNewOpportunityForm()
            }))
        }
        viewModel.getOpportunities()
    }
}
