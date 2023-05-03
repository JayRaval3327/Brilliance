//  Copyright © 2023 LVMH. All rights reserved.

import UIKit
import Combine

open class FormWizardNavigationController<Object, ViewModel: FormWizardViewModel<Object>>: StylableNavigationController {

    private enum Labels {

        static var stepTitleFormat: String {
            MKLocalizedString("generic-form.wizard.navigation-bar.title",
                              comment: "The title for the navigation bar in a form wizard. The first parameter is the page number and the second is the total number of pages.")
        }

        static var cancelButtonTitle: String {
            MKLocalizedString("generic-form.wizard.navigation-bar.cancel",
                              comment: "The cancel button for the navigation bar in a form wizard")
        }

        static var nextButtonTitle: String {
            MKLocalizedString("generic-form.wizard.navigation-bar.next",
                              comment: "The next button for the navigation bar in a form wizard")
        }

    }

    open var viewModel: ViewModel! {
        didSet {
            Task {
                await self.observePagesForControllers()
            }
        }
    }

    private var cancellables = Set<AnyCancellable>()

    private var controllers: [FormWizardStepViewController<Object>] = [] {
        didSet {
            self.configureControllers()
        }
    }

    /// A closure to create a view controller from a given page
    public var pageControllerFactory: ((GenericForm.Page<Object>, FieldRuleDictionary<Object>, CurrentValueSubject<Object, Never>) -> FormWizardStepViewController<Object>)?
    /// A closure to create a controller to display in case of error
    public var errorControllerFactory: ((ErrorDisplayable) -> FormWizardStepViewController<Object>)?
    /// A closure to create a loading contorller for when we don't have data yet
    public var loadingControllerFactory: (([GenericForm.Page<Object>]?) -> FormWizardStepViewController<Object>)?

    open override func viewDidLoad() {
        super.viewDidLoad()
        // Set the initial view controllers to be in the loading state if it has been set
        self.viewControllers = self.loadingControllerFactory.map { [$0(nil)] } ?? []
    }

    private func observePagesForControllers() async {
        for await newStructureResult in self.viewModel.$structure.values {
            switch newStructureResult {
            case .found(let newStructure):
                self.controllers = newStructure.pages.compactMap {
                    return self.pageControllerFactory?($0, newStructure.rules, self.viewModel.data)
                }
                if let firstController = self.controllers.first {
                    self.viewControllers = [firstController]
                }
            case .waiting:
                self.viewControllers = self.loadingControllerFactory.map { [$0(nil)] } ?? []
            case .failed(let error):
                self.viewControllers = self.errorControllerFactory.map { [$0(error)] } ?? []
            case .loading(let loading):
                self.viewControllers = self.loadingControllerFactory.map { [$0(loading?.pages)] } ?? []
            }
            self.setLeftNavigationButton()
        }
    }

    private func presentErrorAlert(context: AlertContext?) {
        guard let context else { return }
        let alert = UIAlertController(title: context.title, message: context.message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: context.primaryButton.title,
                                      style: context.primaryButton.style.alertButtonStyle,
                                      handler: { _ in context.primaryButton.style.action?() }))
        if let secondaryAction = context.secondaryButton {
            alert.addAction(UIAlertAction(title: secondaryAction.title,
                                          style: secondaryAction.style.alertButtonStyle,
                                          handler: { _ in secondaryAction.style.action?() }))
        }
        self.present(alert, animated: true)
    }

    private func configureControllers() {
        // If the controllers are reset, we remove all subscriptions for previous controllers
        // then restart them all
        self.cancellables = Set<AnyCancellable>()
        for (index, controller) in self.controllers.enumerated() {
            controller.onViewLoaded = { [weak self] in
                self?.setRightNavigationButton(stepController: controller)
                self?.setAlertContext()
            }
            controller.title = String(format: Labels.stepTitleFormat, index+1, self.controllers.count)
        }
    }

    private func setLeftNavigationButton() {
        // Set the close button only to the first wizard step
        if let controller = self.viewControllers.first as? FormWizardStepViewController<Object>,
           controller == self.topViewController {
            controller.setLeftBarButtonItem(NavigationButton(title: .text(Labels.cancelButtonTitle),
                                                             action: { self.viewModel.onCloseTap?() }))
        }
    }

    private func setAlertContext() {
        self.viewModel.$alertContext.sink { [weak self] alertContext in
            self?.presentErrorAlert(context: alertContext)
        }.store(in: &self.cancellables)
    }

    private func setRightNavigationButton(stepController: FormWizardStepViewController<Object>) {
        self.viewModel.$isPageLoading.combineLatest(stepController.viewModel.$isValidForm).sink { [weak self] isLoading, isValidForm in
            guard let self, stepController == self.topViewController else { return }
            stepController.viewModel.isLoading = isLoading
            if isLoading {
                stepController.setRightBarButtonItem(NavigationButton.loading)
            } else if stepController == self.controllers.last {
                stepController.setRightBarButtonItem(NavigationButton(title: .text(self.viewModel.doneButtonTitle),
                                                                      isEnabled: isValidForm,
                                                                      action: {
                    self.handleNavigationBarButtonPressed(onValidationSuccess: {
                        self.viewModel.saveForm()
                    })
                }))
            } else {
                stepController.setRightBarButtonItem(NavigationButton(title: .text(Labels.nextButtonTitle),
                                                                      isEnabled: isValidForm,
                                                                      action: {
                    guard let topViewController = self.topViewController as? FormWizardStepViewController<Object> else { return }

                    self.handleNavigationBarButtonPressed(onValidationSuccess: {
                        let index = self.controllers.firstIndex(of: topViewController) ?? 0
                        self.pushViewController(self.controllers[index+1], animated: true)
                    })
                }))
            }
        }.store(in: &self.cancellables)
    }

    private func handleNavigationBarButtonPressed(onValidationSuccess: @escaping () -> Void) {
        // Get the top view controller so we know if we have to validate
        guard let topViewController = self.topViewController as? FormWizardStepViewController<Object> else { return }

        // If the page already validated with with no change go to the next page without running page validation again
        if topViewController.viewModel.hasValidated && topViewController.viewModel.isValidForm {
            onValidationSuccess()
            return
        }

        // Get the page so we can send it to the validation
        guard let page = topViewController.viewModel.page.value else { return }

        self.viewModel.validatePage(page: page, data: self.viewModel.data.value, onValidated: { validationResult in
            topViewController.viewModel.errors = []
            topViewController.viewModel.hasValidated = true
            switch validationResult {
            case .success:
                onValidationSuccess()
            case .failure(let failure):
                switch failure {
                case .fields(let errors):
                    topViewController.viewModel.errors = errors
                    topViewController.viewModel.isValidForm = errors.allSatisfy { !$0.blocksNextPage }
                case .general(let error):
                    self.viewModel.showGeneralValidationError(error: error)
                }
            }
        })
    }
}

private extension AlertContext.ButtonStyle {

    var alertButtonStyle: UIAlertAction.Style {
        switch self {
        case .cancel:
            return .cancel
        case .default:
            return .default
        case .destructive:
            return .destructive
        }
    }

    var action: AlertContext.ButtonAction? {
        switch self {
        case .cancel(let action):
            return action
        case .default(let action), .destructive(let action):
            return action
        }
    }
}
