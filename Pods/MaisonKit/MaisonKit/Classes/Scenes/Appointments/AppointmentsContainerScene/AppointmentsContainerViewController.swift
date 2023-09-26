//  Copyright © 2023 LVMH. All rights reserved.

import Foundation
import StylableSwiftUI
import Combine

final class AppointmentsContainerViewController: TabBarRootViewController<AppointmentsContainerView> {

    private enum Labels {
        static let title = MKLocalizedString("appointments-container.navigationBar.title",
                                             comment: "The title to show in the navigation bar for the main appointments scene")
    }

    private var cancellables = Set<AnyCancellable>()

    var viewModel: AppointmentsContainerViewModel! {
        didSet {
            self.childView = AppointmentsContainerView(viewModel: viewModel)
        }
    }

    override var stylistSection: String? {
        return "appointments"
    }

    override var tabBarImageIcon: String { return "icon-calendar" }
    override var tabBarTitle: String { return MKLocalizedString("tab.appointments.title", comment: "The tab icon title for Appointments") }

    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = Labels.title
        self.setRightBarButtonItem(NavigationButton(title: .image(.styledImage(identifier: "icon-add")),
                                                    accessibilityIdentifier: "add_appointment",
                                                    action: self.viewModel.presentBookAppointment))

        self.viewModel.fetchAppointments()
    }
}
