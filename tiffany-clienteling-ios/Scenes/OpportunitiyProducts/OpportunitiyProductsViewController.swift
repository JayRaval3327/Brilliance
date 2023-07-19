// 
//  OpportunitiyProductsViewController.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-07-18.
//

import UIKit
import MaisonKit

final class OpportunitiyProductsViewController: StylableViewController<OpportunitiyProductsView> {

    var viewModel: OpportunitiyProductsViewModel! {
        didSet {
            self.childView = OpportunitiyProductsView(viewModel: viewModel)
        }
    }
    
    private enum Labels {
        static let saveTitle = MKLocalizedString("opportunity.product.navigationBar.trailing.save.title", comment: "")
        static let cancelTitle = MKLocalizedString("opportunity.product.navigationBar.leading.title", comment: "")
        static let doneTitle = MKLocalizedString("opportunity.product.navigationBar.trailing.done.title", comment: "")
        static let title = MKLocalizedString("opportunity.product.navigationBar.title", comment: "")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        viewModel.fetchOpprtunityProducts()
        self.title = Labels.title
//        self.setLeftBarButtonItem(NavigationButton(title: .text(Labels.cancelTitle), action: { [weak self] in
//            self?.viewModel.didTapClose()
//        }))
        
        self.setRightBarButtonItem(NavigationButton(title: .text(Labels.doneTitle), action: { [weak self] in
            self?.viewModel.didTapClose()
        }))
    }
}
