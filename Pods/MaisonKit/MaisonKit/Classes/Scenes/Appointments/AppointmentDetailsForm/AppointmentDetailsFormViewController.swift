// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import Combine

final class AppointmentDetailsFormViewController: StylableViewController<AppointmentDetailsFormView> {

    private enum Labels {
        // View mode
        static let readFormTitle = MKLocalizedString("appointment-details.navigationBar.title",
                                                     comment: "Title for appointment details navigation bar")
        static let editButtonTitle = MKLocalizedString("appointment-details.navigationBar.edit-button.title",
                                                       comment: "Title for appointment details edit button in the navigation bar")
        static let closeButtonTitle = MKLocalizedString("appointment-details.navigationBar.leading.close",
                                                        comment: "Title for the navigation bar button to close the appointment details screen")

        // Edit mode
        static let editFormTitle = MKLocalizedString("edit-appointment.navigationBar.title",
                                                     comment: "Title for edit appointment navigation bar")
        static let saveButtonTitle = MKLocalizedString("edit-appointment.navigationBar.trailing.save",
                                                       comment: "Title for the save button in edit an appointment navigation bar")
        static let cancelButtonTitle = MKLocalizedString("edit-appointment.navigationBar.leading.cancel",
                                                         comment: "Title for the navigation bar button to cancel the editing of an appointment")
    }

    private var cancellables = Set<AnyCancellable>()

    var viewModel: AppointmentDetailsFormViewModel! {
        didSet {
            self.childView = AppointmentDetailsFormView(viewModel: self.viewModel)
        }
    }

    override var stylistSection: String? {
        return self.viewModel.mode.isReadOnly ? "clients" : "clients/create"
    }

    var onClose: ((UIViewController) -> Void)?

    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = self.viewModel.mode.isReadOnly ? Labels.readFormTitle : Labels.editFormTitle
        self.viewModel.fetchAppointment()

        if self.viewModel.mode.isReadOnly {
            self.createEditButton()

            // Create close button if VC is presented
            if self.onClose != nil {
                self.setLeftBarButtonItem(NavigationButton(title: .text(Labels.closeButtonTitle),
                                                           action: { [weak self] in
                    self?.didTapClosePresented()
                }))
            }
        } else {
            self.setLeftBarButtonItem(NavigationButton(title: .text(Labels.cancelButtonTitle), action: self.viewModel.didTapClose))
            self.createSaveButton()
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

    private func createSaveButton() {
        self.viewModel.$isLoading.combineLatest(self.viewModel.$isCancelling).sink { [weak self] isSaving, isCancelling in
            guard let self else { return }
            if isSaving {
                self.setRightBarButtonItem(.loading)
            } else {
                self.setRightBarButtonItem(NavigationButton(title: .text(Labels.saveButtonTitle),
                                                            accessibilityIdentifier: "apply",
                                                            isEnabled: !isCancelling,
                                                            action: self.viewModel.saveAppointment))
            }
        }.store(in: &self.cancellables)
    }

    private func didTapClosePresented() {
        self.onClose?(self)
    }
}
