//
//  AddOpportunityViewController.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-05.
//

import Foundation
import MaisonKit

final class AddOpportunityViewController: StylableViewController<AddOpportunityView> {

    private enum Labels {
        static let title = MKLocalizedString("new.opportunity.title", comment: "")
        static let doneTitle = MKLocalizedString("button.save.save.title", comment: "")
        static let cancelTitle = MKLocalizedString("button.cancel.cancel.title", comment: "")
    }
    
    var viewModel: AddOpportunityViewModel! {
        didSet {
            self.childView = AddOpportunityView(viewModel: viewModel)
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = Labels.title
        
        self.setLeftBarButtonItem(NavigationButton(title: .text(Labels.cancelTitle), action: { [weak self] in
//            self?.viewModel.presentAddProductScreen()
        }))
        
        self.setRightBarButtonItem(NavigationButton(title: .text(Labels.doneTitle), action: { [weak self] in
        }))
        
        viewModel.prepareForm()
    }
}
