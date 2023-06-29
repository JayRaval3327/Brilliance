// 
//  OpportunitiesViewController.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 01/06/2023.
//

import UIKit
import MaisonKit

final class OpportunitiesViewController: StylableViewController<OpportunitiesView> {

    private enum Labels {
        static let title = MKLocalizedString("opportunities.title", comment: "")
    }
    
    var viewModel: OpportunitiesViewModel! {
        didSet {
            self.childView = OpportunitiesView(viewModel: viewModel)
        }
    }

    private var task: Task<Void, Never>?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = Labels.title
        self.setRightBarButtonItem(NavigationButton(title: .image(.disk(name: "icon-add")), action: { [weak self] in
            self?.viewModel.presentNewOpportunityForm()
        }))
        
        self.task = Task {
            await viewModel.fetchOpportunities()
            task = nil
        }
    }
}
