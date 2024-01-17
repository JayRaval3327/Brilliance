// Copyright © 2023 LVMH. All rights reserved.

import UIKit
import Combine
import StylableSwiftUI

final class DCMOptionsViewController: FormWizardNavigationController<AnyFormData, DCMOptionsViewModel> {

    override func viewDidLoad() {
        super.viewDidLoad()
        self.viewModel.fetchDCMOptions()
    }
}
