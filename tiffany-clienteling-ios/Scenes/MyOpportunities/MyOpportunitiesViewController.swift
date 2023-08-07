// 
//  MyOpportunitiesViewController.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-08-07.
//

import UIKit
import MaisonKit
import StylableSwiftUI

final class MyOpportunitiesViewController: StylableViewController<MyOpportunitiesView> {

    var viewModel: MyOpportunitiesViewModel! {
        didSet {
            self.childView = MyOpportunitiesView(viewModel: viewModel)
        }
    }
    
    private enum Labels {
        static let myOpportunityHeadingTitle = MKLocalizedString("my.opportunities.heading.title", comment: "The title for the my opportunity heading")
    }
    
    var tabBarImageIcon: String { return "icon-dashboard" }
    var tabBarTitle: String { return MKLocalizedString("tab.dashboard.title", comment: "The tab icon title for Dashboard") }

    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = Labels.myOpportunityHeadingTitle
        
        self.setRightBarButtonItem(NavigationButton(title: .image(.disk(name: "icon-add")), action: { [weak self] in
            self?.viewModel.presentNewOpportunityForm()
        }))
        self.viewModel.getOpportunities()
    }
}
