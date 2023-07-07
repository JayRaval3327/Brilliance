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
        static let title = MKLocalizedString("product-details.title", comment: "")
        static let addTitle = MKLocalizedString("product-details.navigationBar.trailing.add.title", comment: "")
    }
    
    private var task: Task<Void, Never>?

    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = Labels.title
        
        self.configureTrailingBarButtons()
    }
    
    private func configureTrailingBarButtons() {
        if viewModel.isSaving{
            self.setRightBarButtonItem(.loading)
        }
        else{
            self.setRightBarButtonItem(NavigationButton(title: .text(Labels.addTitle), action: { [weak self] in
                self?.task = Task {
                    await self?.viewModel.addProductToOpprtunity()
                }
            }))
        }
    }
}
