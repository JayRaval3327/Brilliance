//  Copyright © 2023 LVMH. All rights reserved.

import Foundation
import Combine

final class EditAppointmentViewController: StylableViewController<EditAppointmentView> {

    private enum Labels {
        static let title = MKLocalizedString("edit-appointment.navigationBar.title",
                                             comment: "Title for edit appointment navigation bar")
        static let saveButtonTitle = MKLocalizedString("edit-appointment.navigationBar.trailing.save",
                                                       comment: "Title for the save button in edit an appointment navigation bar")
        static let cancelButtonTitle = MKLocalizedString("edit-appointment.navigationBar.leading.cancel",
                                                         comment: "Title for the navigation bar button to cancel the editing of an appointment")
    }

    private var cancellables = Set<AnyCancellable>()

    var viewModel: EditAppointmentViewModel! {
        didSet {
            self.childView = EditAppointmentView(viewModel: self.viewModel)
        }
    }

    override var stylistSection: String? {
        "appointments"
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = Labels.title
        self.viewModel.fetchAppointment()

        self.setLeftBarButtonItem(NavigationButton(title: .text(Labels.cancelButtonTitle), action: self.viewModel.didTapClose))
        self.createSaveButton()
    }

    private func createSaveButton() {
        self.viewModel.$isLoading.combineLatest(self.viewModel.$isCancelling, self.viewModel.$isSavingEnabled).sink { [weak self] isSaving, isCancelling, isSavingEnabled in
            guard let self else { return }
            if isSaving {
                self.setRightBarButtonItem(.loading)
            } else {
                self.setRightBarButtonItem(NavigationButton(title: .text(Labels.saveButtonTitle),
                                                            accessibilityIdentifier: "apply",
                                                            isEnabled: !isCancelling && isSavingEnabled,
                                                            action: self.viewModel.saveAppointment))
            }
        }.store(in: &self.cancellables)
    }
}
