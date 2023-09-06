//
//  AlertPresenter.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 04/07/2023.
//

import Foundation
import MaisonKit
import UIKit

struct AlertNotificationKey {
    static let alertTitle = "alertTitle"
    static let alertMessage = "alertMessage"
    static let alertActions = "alertActions"
}

struct AlertAction {
    
    private enum Labels {
        static let alertYesButtonText = MKLocalizedString("alert-presenter.yes-button.title",
                                                          comment: "the alert yes button to show when presenting an alert")
        static let alertNoButtonText = MKLocalizedString("alert-presenter.no-button.title",
                                                         comment: "the alert no button to show when presenting an alert")
    }
    
    let title: String
    let style: UIAlertAction.Style
    let type: ActionType

    init(title: String, style: UIAlertAction.Style = .default, type: ActionType) {
        self.title = title
        self.style = style
        self.type = type
    }
    
    init(title: String, style: UIAlertAction.Style = .default, action: @escaping () -> Void) {
        self.title = title
        self.style = style
        self.type = .actionExecutor(action: action)
    }
    
    static func cancel() -> AlertAction {
        return AlertAction(title: Labels.alertNoButtonText, style: .cancel) {}
    }
    
    static func confirm(title: String = Labels.alertYesButtonText,
                        perform action: @escaping () -> Void = { }) -> AlertAction {
        return AlertAction(title: Labels.alertYesButtonText, action: action)
    }
}

/// A utility class to handle presentation of a `UIAlertController`. This class
/// listens for notifications to display a `UIAlert`, retrieves the details of the alert from the user info dictionary
/// in the notification and displays the alert.
/// If you want to display alerts in your application, you should create a `AlertPresenter` instance in your
/// scene delegate (or anywhere else you want).
/// Do not release the instance of the presenter until your app exists.
final class AlertPresenter {
    
    private let windowScene: UIWindowScene
    private let sceneFactory: SceneFactory
    
    init(windowScene: UIWindowScene, sceneFactory: SceneFactory) {
        self.windowScene = windowScene
        self.sceneFactory = sceneFactory
        
        Task {
           await self.listenToAlerts()
        }
    }
    
    @MainActor
    private func listenToAlerts() async {
        let notifications = NotificationCenter.default.notifications(named: AlertPresenter.showAlertNotification)
        for await notification in notifications {
            guard let userInfo = notification.userInfo,
                  let title = userInfo[AlertNotificationKey.alertTitle] as? String else { return }
            let message = userInfo[AlertNotificationKey.alertMessage] as? String
            let actions = userInfo[AlertNotificationKey.alertActions] as? [AlertAction]
            self.presentAlert(title: title, message: message, actions: actions)
        }
    }
    
    private func presentAlert(title: String, message: String? = nil, actions: [AlertAction]?) {
        let controller = UIAlertController(title: title, message: message, preferredStyle: .alert)
        if let actions {
            for action in actions {
                controller.addAction(UIAlertAction(title: action.title,
                                                   style: action.style) { _ in
                    self.handleActionType(actionType: action.type)
                })
            }
        }
        self.topViewController?.present(controller, animated: true, completion: nil)
    }
    
    func presentAlert(presentingController: UIViewController,
                      title: String,
                      message: String? = nil,
                      actions: [AlertAction]?) {
        let controller = UIAlertController(title: title, message: message, preferredStyle: .alert)
        if let actions {
            for action in actions {
                controller.addAction(UIAlertAction(title: action.title,
                                                   style: .default) { _ in
                    self.handleActionType(actionType: action.type)
                })
            }
        }
        presentingController.present(controller, animated: true)
    }

    private var topViewController: UIViewController? {
        UIApplication.shared.topViewController(windowScene: self.windowScene)
    }
    
    private func handleActionType(actionType: ActionType) {
        let handler = ActionTypeHandler { controller in
            controller.dismiss(animated: true)
        } handleActionType: { [weak self] action in
            self?.handleActionType(actionType: action)
        }

        switch actionType {
        case .routeDescriptorProvider(let routeDescriptorFactory, let style):
            let scene = sceneFactory.retrieveScene(with: routeDescriptorFactory(handler))
            self.presentScene(scene: scene, style: style)
        
        case .sceneProvider(let factory, let style):
            let scene = factory(handler)
            self.presentScene(scene: scene, style: style)
        
        case .actionExecutor(let action):
            action()
        }
    }
    
    private func presentScene(scene: any Scene, style: PresentationStyle) {
        guard let topViewController else { return }
        let controller = sceneFactory.createViewController(scene)
        if case .modal(let embedInNavigationController, let detents) = style {
            let controllerToPresent = embedInNavigationController ? StylableNavigationController(rootViewController: controller) : controller
            controllerToPresent.sheetPresentationController?.detents = detents ?? []
            topViewController.present(controllerToPresent, animated: true)
        } else {
            topViewController.present(controller, animated: true)
        }
    }
}

extension AlertPresenter {
    static func show(title: String, message: String? = nil, actions: [AlertAction] = []) {
        var userInfo: [AnyHashable: Any] = [
            AlertNotificationKey.alertTitle: title,
            AlertNotificationKey.alertActions: actions
        ]
        if let message {
            userInfo[AlertNotificationKey.alertMessage] = message
        }
        NotificationCenter.default.post(name: AlertPresenter.showAlertNotification,
                                        object: nil,
                                        userInfo: userInfo)
    }
}

private extension AlertPresenter {
    static let showAlertNotification = Foundation.Notification.Name(rawValue: "brilliance.showAlert")
}
