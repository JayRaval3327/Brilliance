// 
//  JewelryBoxFilterViewController.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-09-22.
//

import UIKit
import MaisonKit
import Combine

final class JewelryBoxFilterViewController: StylableViewController<GenericForm.FormView<JewelryBoxFilterData>> {
    
    private enum Labels {
        static let title = MKLocalizedString("jewelry.filter.title", comment: "")
        static let doneTitle = MKLocalizedString("jewelry.filter.button.done.title", comment: "")
        static let cancelTitle = MKLocalizedString("jewelry.filter.button.cancel.title", comment: "")
    }
    
    var viewModel: JewelryBoxFilterViewModel! {
        didSet {
            self.childView = GenericForm.FormView(viewModel: viewModel)
        }
    }
    
    private var cancellables = Set<AnyCancellable>()

    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = Labels.title
        self.setLeftBarButtonItem(NavigationButton(title: .text(Labels.cancelTitle), action: { [weak self] in
            self?.viewModel.didTapCancel()
        }))
        self.setDoneButton()
        viewModel.prepareForm()
    }
    
    func setDoneButton() {
        self.viewModel.$isValidForm.sink { [weak self] isValid in
            self?.setRightBarButtonItem(NavigationButton(title: .text(Labels.doneTitle),
                                                        isEnabled: isValid,
                                                        action: { [weak self] in
                self?.viewModel.saveFilter()
            }))
        }
        .store(in: &self.cancellables)
    }
}
