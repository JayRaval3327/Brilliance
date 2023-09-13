//  Copyright © 2023 LVMH. All rights reserved.

import UIKit
import Combine
import SwiftUI
import StylableSwiftUI

final class AvatarPickerViewController: StylableViewController<AvatarPickerView> {

    private enum Labels {
        static let navigationBarApplyButtonTitle = MKLocalizedString("avatar.picker.navigationBar.trailing.apply",
                                                                     comment: "Title for the apply button in the avatar picker navigation bar")
        static let navigationBarCancelButtonTitle = MKLocalizedString("avatar.picker.navigationBar.leading.cancel",
                                                                      comment: "Title for the apply button in the avatar picker navigation bar")
    }

    private var cancellables = Set<AnyCancellable>()

    override var stylistSection: String? {
        return self.viewModel.stylistSection?.description
    }

    var viewModel: AvatarPickerViewModel! {
        didSet {
            self.childView = AvatarPickerView(viewModel: self.viewModel)
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        self.title = self.viewModel.title
        createApplyButton()

        if let onDismiss = self.viewModel.onDismiss {
            self.setLeftBarButtonItem(NavigationButton(title: .text(Labels.navigationBarCancelButtonTitle), action: onDismiss))
        }
    }

    private func createApplyButton() {
        self.viewModel.enableApplyButton.sink { [weak self] isEnabled in
            guard let self else { return }
            self.setRightBarButtonItem(
                NavigationButton(title: .text(Labels.navigationBarApplyButtonTitle),
                                 accessibilityIdentifier: "apply_button",
                                 isEnabled: isEnabled,
                                 action: self.viewModel.didTapApply))
        }.store(in: &self.cancellables)
    }
}
