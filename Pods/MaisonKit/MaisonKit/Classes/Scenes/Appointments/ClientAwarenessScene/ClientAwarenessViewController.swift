// Copyright © 2023 LVMH. All rights reserved.

import UIKit
import StylableSwiftUI
import Combine

final class ClientAwarenessViewController: StylableViewController<ClientAwarenessView> {

    var viewModel: ClientAwarenessViewModel! {
        didSet {
            self.childView = ClientAwarenessView(viewModel: self.viewModel)
        }
    }

    override var stylistSection: String? {
         return "clients/profile"
     }

    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = self.viewModel.pageTitle
        self.isModalInPresentation = true
        self.viewModel.fetchOutreachChannels()
    }
}
