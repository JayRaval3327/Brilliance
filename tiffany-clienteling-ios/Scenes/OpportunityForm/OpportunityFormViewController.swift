//
//  OpportunityFormViewController.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-05.
//

import Foundation
import MaisonKit

final class OpportunityFormViewController: StylableViewController<OpportunityFormView> {

    private enum Labels {
        static let title = MKLocalizedString("opportunity.form.title", comment: "")
        static let saveTitle = MKLocalizedString("opportunity.form.navigationBar.trailing.save.title", comment: "")
        static let cancelTitle = MKLocalizedString("opportunity.form.navigationBar.leading.title", comment: "")
        static let nextTitle = MKLocalizedString("opportunity.form.navigationBar.trailing.next.title", comment: "")
    }
    
    var viewModel: OpportunityFormViewModel! {
        didSet {
            self.childView = OpportunityFormView(viewModel: viewModel)
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = Labels.title
        
        self.setLeftBarButtonItem(NavigationButton(title: .text(Labels.cancelTitle), action: { [weak self] in
            self?.viewModel.didTapClose()
        }))
        
        self.setRightBarButtonItem(NavigationButton(title: .text(Labels.nextTitle), action: { [weak self] in
            self?.viewModel.presentAddProductScreen()
        }))
        
        viewModel.prepareForm()
    }
}
