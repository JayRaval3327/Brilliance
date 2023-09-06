//  Copyright © 2022 LVMH. All rights reserved.

import UIKit
import Combine

final class EditClientWizardViewController: FormWizardNavigationController<AnyFormData, EditClientWizardViewModel> {

    override func viewDidLoad() {
        super.viewDidLoad()
        self.presentationController?.delegate = self
        self.viewModel.secureSceneOnOpen { [weak self] in
            self?.viewModel.fetchPages()
        }
    }
}

extension EditClientWizardViewController: UIAdaptivePresentationControllerDelegate {
    func presentationControllerShouldDismiss(_ presentationController: UIPresentationController) -> Bool {
        return false
    }
}
