//  Copyright © 2023 LVMH. All rights reserved.

import UIKit

final class TaskDetailsViewController: StylableViewController<TaskDetailsView> {

    private enum Labels {
        static let title = MKLocalizedString("task-details.navigationBar.title",
                                             comment: "The title to show in the navigation bar for the task details scene")
    }

    var viewModel: TaskDetailsViewModel! {
        didSet {
            self.childView = TaskDetailsView(viewModel: viewModel)
        }
    }

    override var stylistSection: String? {
        return "tasks"
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = Labels.title
        self.viewModel.fetchTask()
    }
}
