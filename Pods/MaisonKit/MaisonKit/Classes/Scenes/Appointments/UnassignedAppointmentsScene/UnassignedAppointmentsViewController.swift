//  Copyright © 2023 LVMH. All rights reserved.

import UIKit
import Combine

final class UnassignedAppointmentsViewController: StylableViewController<UnassignedAppointmentsView> {

    private enum Labels {
        static let title = MKLocalizedString("unassigned-appointments.navigationBar.title",
                                             comment: "The title to show in the navigation bar for the unassigned appointments scene")
    }

    var viewModel: UnassignedAppointmentsViewModel! {
        didSet {
            self.childView = UnassignedAppointmentsView(viewModel: viewModel)
        }
    }

    override var stylistSection: String? {
        "appointments"
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = Labels.title
        self.viewModel.fetchTimelineDetails()
    }
}
