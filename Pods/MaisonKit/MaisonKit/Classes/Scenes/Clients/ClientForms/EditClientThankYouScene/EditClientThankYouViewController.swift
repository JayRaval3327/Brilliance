//  Copyright © 2023 LVMH. All rights reserved.

import UIKit
import StylableSwiftUI

final class EditClientThankYouViewController: StylableViewController<EditClientThankYouView> {

    private enum Labels {
        static let closeButtonTitle = MKLocalizedString("clients.welcome-client.navigation-bar.close.title",
                                                        comment: "The close navigation bar button title ion welcome client screen after creating a client")
    }

    var viewModel: EditClientThankYouViewModel! {
        didSet {
            self.childView = EditClientThankYouView(viewModel: self.viewModel)
        }
    }

    override var stylistSection: String? {
        return "clients/create"
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        self.setLeftBarButtonItem(NavigationButton(title: .text(Labels.closeButtonTitle), action: self.viewModel.onDismiss))
        self.viewModel.fetchClientDetails()
    }
}
