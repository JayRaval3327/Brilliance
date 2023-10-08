//  Copyright © 2023 LVMH. All rights reserved.

import UIKit

final class VirtualConsultationViewController: StylableViewController<VirtualConsultationView> {
    private enum Labels {
        static let navigationBarTitle = MKLocalizedString("virtual-consultation.title",
                                                          comment: "Title for the virtual consulation screen")
        static let navigationBarLeaveButtonTitle = MKLocalizedString("virtual-consultation.navigationBar.leading.leave-button.title",
                                                                     comment: "Title for the navigation bar button that leave the consultation")
    }
    var onLeave: (() -> Void)?
    var viewModel: VirtualConsultationViewModel! {
        didSet {
            self.childView = VirtualConsultationView(viewModel: viewModel)
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        self.isModalInPresentation = true
        self.title = Labels.navigationBarTitle
        if let onLeave {
            self.setLeftBarButtonItem(NavigationButton(title: .text(Labels.navigationBarLeaveButtonTitle),
                                                       accessibilityIdentifier: "leave_button",
                                                       action: self.viewModel.presentLeavingConfirmation))
        }
    }
}
