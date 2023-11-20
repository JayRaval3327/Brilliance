// 
//  OpportunityProductDetailsViewController.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-22.
//

import Foundation
import MaisonKit
import StylableSwiftUI
import Combine

final class OpportunityProductDetailsViewController: StylableViewController<OpportunityProductDetailsView> {
    
    var viewModel: OpportunityProductDetailsViewModel! {
        didSet {
            self.childView = OpportunityProductDetailsView(viewModel: viewModel)
        }
    }
    
    private var cancellables = Set<AnyCancellable>()
    
    enum Labels {
        static let title = MKLocalizedStringEnglishFallBack("product-details.title",
                                                            comment: "The title of the product details page when viewing a product of an opportunity")
        static let addTitle = MKLocalizedStringEnglishFallBack("product-details.navigationBar.trailing.add.title",
                                                               comment: "The add button title of the product details page when viewing a product of an opportunity")
        static let saveTitle = MKLocalizedStringEnglishFallBack("opportunity.product.navigationBar.trailing.save.title",
                                                                comment: "The save button title of the product details page when viewing a product of an opportunity")
    }
    
    private var task: Task<Void, Never>?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = Labels.title
        self.configureTrailingBarButtons()
        self.configureBackButton()
        self.viewModel.logViewAnalytics()
    }
    
    private func configureBackButton() {
        self.viewModel.$isSaving
            .sink { [weak self] isEnabled in
                self?.navigationItem.setHidesBackButton(isEnabled, animated: isEnabled)
                self?.navigationController?.interactivePopGestureRecognizer?.isEnabled = isEnabled
            }
            .store(in: &self.cancellables)
    }
    
    private func configureTrailingBarButtons() {
        self.viewModel.$isSaving
            .sink { [weak self] (isSaving) in
                guard let self = self else { return }
                if isSaving {
                    self.setRightBarButtonItem(.loading)
                } else {
                    self.setRightBarButtonItem(NavigationButton(title: .text(self.viewModel.performAdd ? Labels.addTitle : Labels.saveTitle), action: { [weak self] in
                        self?.task = Task {
                            await self?.viewModel.addProductToOpprtunity()
                        }
                    }))
                }
            }.store(in: &self.cancellables)
    }
}
