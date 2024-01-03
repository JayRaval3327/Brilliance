// 
//  ManualInteractionFormViewController.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 02/01/2024.
//

import UIKit
import StylableSwiftUI
import MaisonKit
import Combine

final class ManualInteractionFormViewController: StylableViewController<GenericForm.FormView<ManualInteractionFormData>> {

    private enum Labels {
        static let title = MKLocalizedStringEnglishFallBack("offline-outreach.navigationBar.title",
                                             comment: "Title for offline outreach navigation bar")
        static let cancelButtonTitle = MKLocalizedStringEnglishFallBack("offline-outreach.navigationBar.leading.cancel",
                                                         comment: "Title for the navigation bar button that cancel offline outreach form")
        static let saveButtonTitle = MKLocalizedStringEnglishFallBack("offline-outreach.navigationBar.trailing.save",
                                                       comment: "Title for the save button in offline outreach navigation bar")
    }
    
    private var cancellables = Set<AnyCancellable>()
    
    var viewModel: ManualInteractionFormViewModel! {
        didSet {
            self.childView = GenericForm.FormView(viewModel: self.viewModel)
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        self.viewModel.onAppear()
        self.title = Labels.title
        self.createCloseButton()
        self.createSaveButton()
    }

    private func createCloseButton() {
        if self.isModal {
            self.setLeftBarButtonItem(NavigationButton(title: .text(Labels.cancelButtonTitle), action: self.viewModel.didTapClose))
        }
    }

    private func createSaveButton() {
        self.viewModel.$isValidForm.combineLatest(self.viewModel.$isLoading).sink { [weak self] isValid, isSaving in
            guard let self else { return }
            if isSaving {
                self.setRightBarButtonItem(.loading)
            } else {
                self.setRightBarButtonItem(NavigationButton(title: .text(Labels.saveButtonTitle),
                                                            accessibilityIdentifier: "save_button",
                                                            isEnabled: isValid,
                                                            action: { [weak self] in self?.viewModel.createInteraction() }))
            }
        }.store(in: &self.cancellables)
    }
}
