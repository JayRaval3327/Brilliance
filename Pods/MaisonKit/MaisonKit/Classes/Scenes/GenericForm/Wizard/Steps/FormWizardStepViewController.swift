//  Copyright © 2023 LVMH. All rights reserved.

import UIKit
import Combine

/// A parent controller for presenting steps in a wizard. You may subclass this controller to add custom functionality to your steps, if required.
/// Usually that means that you have created your own `Scene`.
open class FormWizardStepViewController<Object>: StylableViewController<FormWizardStepView<Object>> {

    public var viewModel: FormWizardStepViewModel<Object>! {
        didSet {
            self.childView = FormWizardStepView(viewModel: self.viewModel)
        }
    }

    public override var stylistSection: String? {
        return self.viewModel.stylistPath
    }

    var onViewLoaded: (() -> Void)?

    public override func viewDidLoad() {
        super.viewDidLoad()
        self.onViewLoaded?()
    }
}
