// 
//  OpportunitiyProductsViewController.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-07-18.
//

import UIKit
import MaisonKit
import Combine

final class OpportunitiyProductsViewController: StylableViewController<OpportunitiyProductsView> {

    var viewModel: OpportunitiyProductsViewModel! {
        didSet {
            self.childView = OpportunitiyProductsView(viewModel: viewModel)
        }
    }
    
    private var task: Task<Void, Never>?
    private var cancellables = Set<AnyCancellable>()
    
    private enum Labels {
        static let saveTitle = MKLocalizedString("opportunity.product.navigationBar.trailing.save.title", comment: "")
        static let cancelTitle = MKLocalizedString("opportunity.product.navigationBar.trailing.cancel.title", comment: "")
        static let title = MKLocalizedString("opportunity.product.navigationBar.title", comment: "")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = Labels.title
        configureLeadingBarButtons()
        configureTrailingBarButtons()
        self.configureSwipeToDismiss()
        self.viewModel.logViewAnalytics()
    }
	
    private func configureSwipeToDismiss() {
        self.viewModel.$isSaving
            .weakAssign(to: \.isModalInPresentation, on: self)
            .store(in: &self.cancellables)
    }
    
    private func configureLeadingBarButtons() {
        self.viewModel.$isSaving
            .map { !$0 }
            .sink { [weak self] isEnabled in
                self?.setLeftBarButtonItem(NavigationButton(title: .text(Labels.cancelTitle),
                                                            isEnabled: isEnabled,
                                                            action: { [weak self] in
                    self?.viewModel.didTapClose()
                }))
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
                    self.setRightBarButtonItem(NavigationButton(title: .text(Labels.saveTitle ), action: { [weak self] in
                        self?.task = Task {
                            await self?.viewModel.upsertProducts()
                        }
                    }))
                }
            }.store(in: &self.cancellables)
    }
}
