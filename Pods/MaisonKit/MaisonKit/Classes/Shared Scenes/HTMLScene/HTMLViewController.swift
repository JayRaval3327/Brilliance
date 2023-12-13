//  Copyright © 2023 LVMH. All rights reserved.

import UIKit

final class HTMLViewController: StylableViewController<HTMLView> {

    private enum Labels {
        static let navigationBarCloseButtonTitle = MKLocalizedString("html.navigationBar.leading.close.title",
                                                                     comment: "Title for close button in the html screen")
    }

    var viewModel: HTMLViewModel! {
        didSet {
            self.childView = HTMLView(viewModel: viewModel)
        }
    }

    var onClose: (() -> Void)?

    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = self.viewModel.pageTitle

        if let onClose {
            self.setLeftBarButtonItem(NavigationButton(title: .text(Labels.navigationBarCloseButtonTitle),
                                                       action: onClose))
        }
    }
}
