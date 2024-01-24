//  Copyright © 2023 LVMH. All rights reserved.

import UIKit
import Combine

/// Manages the presentation of a list selection view
public final class StandardSelectionListViewController: StylableViewController<StandardSelectionListViewItem> {

    var viewModel: StandardSelectionListViewModel! {
        didSet {
            self.childView = StandardSelectionListViewItem(viewModel: viewModel)
        }
    }

    override public var stylistSection: String? {
        "\(self.viewModel.stylistHostingPath.map { $0 + "/" } ?? "")filters"
    }

    private var cancellables = Set<AnyCancellable>()

    override public func viewDidLoad() {
        super.viewDidLoad()
        self.title = self.viewModel.title

        self.createDoneBarButton()
        if let onDismiss = self.viewModel.onDismiss {
            self.createDismissBarButton(onDismiss: onDismiss)
        }
    }

    private func createDoneBarButton() {
        self.viewModel.$isValidSelection.sink { _ in } receiveValue: { isValid in
            self.setRightBarButtonItem(NavigationButton(title: .text(self.viewModel.doneButtonTitle),
                                                        isEnabled: isValid,
                                                        action: self.viewModel.onDone))
        }.store(in: &self.cancellables)
    }

    private func createDismissBarButton(onDismiss: @escaping () -> Void) {
        self.setLeftBarButtonItem(NavigationButton(title: .text(SelectionListLabels.navigationBarCancelButtonTitle), action: onDismiss))
    }
}
