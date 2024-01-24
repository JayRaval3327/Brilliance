//  Copyright © 2023 LVMH. All rights reserved.

import UIKit
import Combine

final class TasksViewController: TabBarRootViewController<TasksView> {

    private enum Labels {
        static let title = MKLocalizedString("tasks.navigationBar.title",
                                             comment: "The title to show in the navigation bar for the tasks management scene")
    }

    var viewModel: TasksViewModel! {
        didSet {
            self.childView = TasksView(viewModel: viewModel)
        }
    }

    override var stylistSection: String? {
        return "tasks"
    }

    override var tabBarImageIcon: String { return "icon-calendar" }
    override var tabBarTitle: String { return MKLocalizedString("tab.tasks.title", comment: "The tab icon title for Tasks") }

    private var cancellables = Set<AnyCancellable>()

    override func viewDidLoad() {
        super.viewDidLoad()
        self.viewModel.fetchTasks()

        self.title = Labels.title
        self.addFiltersButton()
    }

    private func addFiltersButton() {
        self.viewModel.$filters.combineLatest(self.viewModel.$selectedFilters).sink { [weak self] filters, selectedFilters in
            guard let self else { return }
            let badgeTitle = selectedFilters.keys.count > 0 ? "\(selectedFilters.keys.count)" : nil
            self.setRightBarButtonItem(NavigationButton(title: .image(.styledImage(identifier: "icon-filters")),
                                                        accessibilityIdentifier: "filters_button",
                                                        isEnabled: filters.value != nil,
                                                        badgeTitle: badgeTitle,
                                                        action: self.viewModel.presentFilters))
        }
        .store(in: &self.cancellables)
    }
}
