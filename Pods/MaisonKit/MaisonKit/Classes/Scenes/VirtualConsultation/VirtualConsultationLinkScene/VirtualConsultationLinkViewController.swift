//  Copyright © 2023 LVMH. All rights reserved.

import UIKit

final class VirtualConsultationLinkViewController: StylableViewController<VirtualConsultationLinkView> {

    var viewModel: VirtualConsultationLinkViewModel! {
        didSet {
            self.childView = VirtualConsultationLinkView(viewModel: viewModel)
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()
    }
}
