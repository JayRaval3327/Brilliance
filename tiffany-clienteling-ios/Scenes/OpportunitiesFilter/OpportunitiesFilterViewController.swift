// 
//  OpportunitiesFilterViewController.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-12-06.
//

import UIKit
import MaisonKit

final class OpportunitiesFilterViewController: StylableViewController<OpportunitiesFilterView> {

    var viewModel: OpportunitiesFilterViewModel! {
        didSet {
            self.childView = OpportunitiesFilterView(viewModel: viewModel)
        }
    }

    private enum Labels {
        static let title = MKLocalizedString("opportunities-filter.form.title", comment: "The title of the navigation bar in the opportunity form page")
        static let saveButtonTitle = MKLocalizedString("opportunities-filter.form.navigationBar.trailing.title",
                                                       comment: "The save button title of the navigation bar in the opportunity filter form page")
        static let canceButtonlTitle = MKLocalizedString("opportunities-filter.form.navigationBar.leading.title",
                                                         comment: "The cancel button title of the navigation bar in the opportunity filter form page")
    }

    override var stylistSection: String? { "opportunities" }

    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = Labels.title
        self.setLeftBarButtonItem(NavigationButton(title: .text(Labels.canceButtonlTitle), action: { [weak self] in
            self?.viewModel.didTapCancel()
        }))
        
        self.setRightBarButtonItem(NavigationButton(title: .text(Labels.saveButtonTitle), action: { [weak self] in
            self?.viewModel.didTapDone()
        }))
        self.viewModel.logViewAnalytics()
    }
}
