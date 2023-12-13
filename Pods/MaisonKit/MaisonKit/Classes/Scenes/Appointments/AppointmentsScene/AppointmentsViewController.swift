//  Copyright © 2023 LVMH. All rights reserved.

import Foundation
import StylableSwiftUI
import Combine

final class AppointmentsViewController: TabBarRootViewController<AppointmentsView> {

    private enum Labels {
        static let title = MKLocalizedString("appointments-screen.navigationBar.title",
                                             comment: "The title to show in the navigation bar for the main appointments scene")
    }

    private var cancellables = Set<AnyCancellable>()

    var viewModel: AppointmentsViewModel! {
        didSet {
            self.childView = AppointmentsView(viewModel: viewModel)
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
        self.viewModel.fetchAppointments()
        self.createNavigationButtons()
    }

    private func createNavigationButtons() {
        self.viewModel.$isRefreshing.combineLatest(self.viewModel.$displayable).sink { [weak self] isRefreshing, displayable in
            guard let self else { return }
            let bookAppointmentButton: NavigationButton? = {
                if Grants.manager.contains(.bookAnAppointment) {
                    return NavigationButton(title: .image(.styledImage(identifier: "icon-add")),
                                            accessibilityIdentifier: "add_appointment",
                                            action: self.viewModel.presentBookAppointment)
                } else {
                    return nil
                }
            }()
            let refreshButton = NavigationButton.getRefreshButton(isRefreshing: isRefreshing,
                                                                  hasData: displayable.value != nil,
                                                                  onRefresh: self.viewModel.refreshAppointments)
            self.setRightBarButtonItems([bookAppointmentButton, refreshButton].compactMap { $0 })
        }.store(in: &self.cancellables)
    }
}
