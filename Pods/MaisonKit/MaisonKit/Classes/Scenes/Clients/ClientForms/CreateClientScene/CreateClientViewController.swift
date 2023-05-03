// Copyright © 2023 LVMH. All rights reserved.

import UIKit
import StylableSwiftUI

final class CreateClientViewController: FormWizardNavigationController<AnyFormData, CreateClientViewModel> {

    override func viewDidLoad() {
        super.viewDidLoad()
        self.presentationController?.delegate = self
        self.viewModel.secureSceneOnOpen { [weak self] in
            self?.viewModel.fetchPages()
        }
    }
}

extension CreateClientViewController: UIAdaptivePresentationControllerDelegate {
    func presentationControllerShouldDismiss(_ presentationController: UIPresentationController) -> Bool {
        return false
    }
}
