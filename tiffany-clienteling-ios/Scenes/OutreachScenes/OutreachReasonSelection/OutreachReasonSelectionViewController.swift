// 
//  OutreachReasonSelectionViewController.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-07-23.
//

import UIKit
import MaisonKit

final class OutreachReasonSelectionViewController: StylableViewController<OutreachReasonSelectionView> {

    private enum Labels {
        static let navigationBarTitle = MKLocalizedString("outreach.reasons.navigationBar.title",
                                                          comment: "Title for the 'Select reason' screen in outreach")
    }
    
    var viewModel: OutreachReasonSelectionViewModel! {
        didSet {
            self.childView = OutreachReasonSelectionView(viewModel: viewModel)
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = Labels.navigationBarTitle
    }
}
