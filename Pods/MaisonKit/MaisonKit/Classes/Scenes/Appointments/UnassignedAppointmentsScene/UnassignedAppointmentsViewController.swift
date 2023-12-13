//  Copyright © 2023 LVMH. All rights reserved.

import UIKit
import Combine

final class UnassignedAppointmentsViewController: StylableViewController<UnassignedAppointmentsView> {

    private enum Labels {
        static let title = MKLocalizedString("unassigned-appointments.navigationBar.title",
                                             comment: "The title to show in the navigation bar for the unassigned appointments scene")
    }

    private var cancellables = Set<AnyCancellable>()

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
        self.createNavigationButtons()
    }

    private func createNavigationButtons() {
        self.viewModel.$isRefreshing.combineLatest(self.viewModel.$timelineDisplayable).sink { [weak self] isRefreshing, displayable in
            guard let self else { return }
            let refreshButton = NavigationButton.getRefreshButton(isRefreshing: isRefreshing,
                                                                  hasData: displayable.value != nil,
                                                                  onRefresh: self.viewModel.refreshTimelineDetails)
            self.setRightBarButtonItems([refreshButton].compactMap { $0 })
        }.store(in: &self.cancellables)
    }
}
