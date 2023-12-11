//  Copyright © 2023 LVMH. All rights reserved.

import UIKit
import Combine

final class TaskDetailsViewController: StylableViewController<TaskDetailsView> {

    private enum Labels {
        static let title = MKLocalizedString("task-details.navigationBar.title",
                                             comment: "The title to show in the navigation bar for the task details scene")
        static let reopenButtonTitle = MKLocalizedString("task-details.navigationBar.navigationButton.reopen",
                                                         comment: "The navigation bar button title to reopen the task in the task details scene")
    }
    private var cancellables = Set<AnyCancellable>()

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
        self.viewModel.$loading.combineLatest(self.viewModel.$canReopen)
            .sink { [weak self] loadingStatus, canReopen in
                guard let self else { return }

                guard canReopen else {
                    self.setRightBarButtonItems([NavigationButton]())
                    return
                }

                switch loadingStatus {
                case .open:
                    self.setRightBarButtonItem(.loading)
                case .close, .complete, .none:
                    self.setRightBarButtonItem(NavigationButton(title: .text(Labels.reopenButtonTitle),
                                                                accessibilityIdentifier: "reopen_task",
                                                                action: self.viewModel.reopenTask))
                }
            }.store(in: &self.cancellables)
    }
}
