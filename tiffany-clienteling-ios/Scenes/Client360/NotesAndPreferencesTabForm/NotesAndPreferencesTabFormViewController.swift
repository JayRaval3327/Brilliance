// 
//  NotesAndPreferencesTabFormViewController.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 29/05/2023.
//

import UIKit
import StylableSwiftUI
import MaisonKit
import Combine

final class NotesAndPreferencesTabFormViewController: StylableViewController<NotesAndPreferencesTabFormView> {
    
    private enum Labels {
        static let navigationBarCancelTitle = MKLocalizedString("notes-and-preferences.form.navigation-bar.cancel.title",
                                                                comment: "Cancel button shown in the navigation bar of the notes and preferences form screen")
        static let navigationTitle = MKLocalizedString("notes-and-preferences.form.navigation-bar.title",
                                                                comment: "Title shown in the navigation bar of the notes and preferences form screen")
        static let saveButtonTitle = MKLocalizedString("notes-and-preferences.form.navigation-bar.trailing.save",
                                                       comment: "The title of the save button when creating/editing a preferences")
    }
    
    var viewModel: NotesAndPreferencesTabFormViewModel! {
        didSet {
            self.childView = NotesAndPreferencesTabFormView(viewModel: viewModel)
        }
    }
    
    private var task: Task<Void, Never>?
    private var savingTask: Task<Void, Never>?
    private var cancellabes = Set<AnyCancellable>()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = Labels.navigationTitle
        
        self.task = Task {
            await viewModel.fetchDynamicForm()
            task = nil
        }
        
       self.viewModel.$title
            .compactMap { $0 }
            .weakAssign(to: \.title, on: self)
            .store(in: &self.cancellabes)
        
        self.configureLeadingBarButton()
        self.configureTrailingBarButtons()
    }
    
    private func configureLeadingBarButton() {
        self.viewModel.$isSaving
            .map { !$0 }
            .sink { [weak self] isEnabled in
                self?.setLeftBarButtonItem(NavigationButton(title: .text(Labels.navigationBarCancelTitle),
                                                            isEnabled: isEnabled,
                                                            action: { [weak self] in
                    self?.viewModel.didTapCancel()
                }))
                self?.isModalInPresentation = !isEnabled
            }
            .store(in: &self.cancellabes)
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
                                                                action: self.didTapSave))
                }
            }
            .store(in: &self.cancellabes)
    }
    
    private func didTapSave() {
        self.savingTask = Task {
            await self.viewModel.didTapSave()
        }
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        self.task?.cancel()
        self.savingTask?.cancel()
    }
}
