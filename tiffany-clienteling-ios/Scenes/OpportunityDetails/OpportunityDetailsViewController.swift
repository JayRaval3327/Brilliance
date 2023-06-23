// 
//  OpportunityDetailsViewController.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-23.
//

import UIKit
import MaisonKit

final class OpportunityDetailsViewController: StylableViewController<OpportunityDetailsView> {

    var viewModel: OpportunityDetailsViewModel! {
        didSet {
            self.childView = OpportunityDetailsView(viewModel: viewModel)
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()
    }
}
