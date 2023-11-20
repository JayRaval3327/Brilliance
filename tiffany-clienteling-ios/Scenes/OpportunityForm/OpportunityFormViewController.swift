//
//  OpportunityFormViewController.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-05.
//

import Foundation
import MaisonKit
import Combine

final class OpportunityFormViewController: StylableViewController<OpportunityFormView> {
    
    private enum Labels {
        static let title = MKLocalizedString("opportunity.form.title", comment: "The title of the navigation bar in the opportunity form page")
        static let editTitle = MKLocalizedString("opportunity.form.edit.title",
                                                 comment: "The edit button title of the navigation bar in the opportunity form page")
        static let saveButtonTitle = MKLocalizedString("opportunity.form.navigationBar.trailing.save.title",
                                                       comment: "The save button title of the navigation bar in the opportunity form page")
        static let canceButtonlTitle = MKLocalizedString("opportunity.form.navigationBar.leading.title", 
                                                         comment: "The cancel button title of the navigation bar in the opportunity form page")
        static let nextTitle = MKLocalizedString("opportunity.form.navigationBar.trailing.next.title",
                                                 comment: "The next button title of the navigation bar in the opportunity form page")
    }
    
    var viewModel: OpportunityFormViewModel! {
        didSet {
            self.childView = OpportunityFormView(viewModel: viewModel)
        }
    }
    
    private var task: Task<Void, Never>?
    private var savingTask: Task<Void, Never>?
    private var cancellables = Set<AnyCancellable>()

    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = viewModel.isOpportunityEditable ? Labels.editTitle : Labels.title
        
        self.task = Task {
            await viewModel.fetchDynamicForm()
            task = nil
        }
        
        self.configureTrailingBarButtons()
        self.isModalInPresentation = true
        
//        if presentingViewController != nil {
            self.configureLeadingBarButton()
//        }
        self.viewModel.logViewAnalytics()
    }
    
    private func configureLeadingBarButton() {
        self.viewModel.$isSaving
            .map { !$0 }
            .sink { [weak self] isEnabled in
                self?.setLeftBarButtonItem(NavigationButton(title: .text(Labels.canceButtonlTitle),
                                                            isEnabled: isEnabled,
                                                            action: { [weak self] in
                    self?.viewModel.didTapClose()
                }))
            }
            .store(in: &self.cancellables)
    }
    
    private func configureTrailingBarButtons() {
        self.viewModel.$page
            .combineLatest(self.viewModel.$isValidForm)
            .map { $0.value != nil && $1 }
            .combineLatest(self.viewModel.$isSaving)
            .sink { [weak self] isEnabled, isSaving in
                guard let self else { return }
                if isSaving {
                    self.setRightBarButtonItem(.loading)
                } else {
                    self.setRightBarButtonItem(NavigationButton(title: .text(Labels.saveButtonTitle),
                                                                isEnabled: isEnabled,
                                                                action: { [weak self] in self?.didTapSave() }))
                }
            }
            .store(in: &self.cancellables)
    }
    
    private func didTapSave() {
        self.savingTask = Task {
            await self.viewModel.didTapSave()
        }
    }
}
