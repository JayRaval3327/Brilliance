//  Copyright © 2023 LVMH. All rights reserved.

import Foundation
import Combine

final class AppointmentDetailsViewController: StylableViewController<AppointmentDetailsView> {

    private enum Labels {
        static let title = MKLocalizedString("appointment-details.navigationBar.title",
                                             comment: "Title for appointment details navigation bar")
        static let editButtonTitle = MKLocalizedString("appointment-details.navigationBar.edit-button.title",
                                                       comment: "Title for appointment details edit button in the navigation bar")
        static let closeButtonTitle = MKLocalizedString("appointment-details.navigationBar.leading.close",
                                                        comment: "Title for the navigation bar button to close the appointment details screen")
    }

    private var cancellables = Set<AnyCancellable>()

    var viewModel: AppointmentDetailsViewModel! {
        didSet {
            self.childView = AppointmentDetailsView(viewModel: self.viewModel)
        }
    }

    override var stylistSection: String? {
        "appointments"
    }

    var onClose: ((UIViewController) -> Void)?

    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = Labels.title
        self.viewModel.fetchAppointment()

        self.createEditButton()

        // Create close button if VC is presented
        if self.onClose != nil {
            self.setLeftBarButtonItem(NavigationButton(title: .text(Labels.closeButtonTitle),
                                                       action: { [weak self] in
                self?.didTapClosePresented()
            }))
        }
    }

    private func createEditButton() {
        self.viewModel.$displayable.combineLatest(self.viewModel.$isCancelling)
            .receive(on: DispatchQueue.main)
            .sink { [weak self] displayable, isCancelling in
                guard let self else { return }
                if displayable.value?.isEditable == true, !self.viewModel.isCancelled {
                    self.setRightBarButtonItem(NavigationButton(title: .text(Labels.editButtonTitle),
                                                                accessibilityIdentifier: "edit",
                                                                isEnabled: !isCancelling,
                                                                action: self.viewModel.presentEditAppointment))
                } else {
                    self.setRightBarButtonItems([NavigationButton]())
                }
            }.store(in: &self.cancellables)
    }

    private func didTapClosePresented() {
        self.onClose?(self)
    }
}
