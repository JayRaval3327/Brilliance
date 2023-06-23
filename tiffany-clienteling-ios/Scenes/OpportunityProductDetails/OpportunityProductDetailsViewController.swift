// 
//  OpportunityProductDetailsViewController.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-22.
//

import Foundation
import MaisonKit
import StylableSwiftUI

final class OpportunityProductDetailsViewController: StylableViewController<OpportunityProductDetailsView> {

    var viewModel: OpportunityProductDetailsViewModel! {
        didSet {
            self.childView = OpportunityProductDetailsView(viewModel: viewModel)
        }
    }
    
    enum Labels {
        static let title = MKLocalizedString("add-product-details.title", comment: "")
        static let addTitle = MKLocalizedString("add-product-details.navigationBar.trailing.add.title", comment: "")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = Labels.title
        
        self.setRightBarButtonItem(NavigationButton(title: .text(Labels.addTitle), action: { //[weak self] in
            
        }))
    }
}
