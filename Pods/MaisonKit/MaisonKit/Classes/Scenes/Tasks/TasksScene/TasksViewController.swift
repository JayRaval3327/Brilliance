//  Copyright © 2023 LVMH. All rights reserved.

import UIKit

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

    override func viewDidLoad() {
        super.viewDidLoad()
        self.viewModel.fetchTasks()

        self.title = Labels.title
    }
}
