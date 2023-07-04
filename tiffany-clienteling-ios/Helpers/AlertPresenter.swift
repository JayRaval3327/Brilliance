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
    
    static func cancel(title: String) -> AlertAction {
        return AlertAction(title: title, style: .cancel) {}
    }
}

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
            guard let userInfo = notification.userInfo else { return }
            guard let title = userInfo[AlertNotificationKey.alertTitle] as? String else { return }
            let message = userInfo[AlertNotificationKey.alertMessage] as? String
            let actions = (userInfo[AlertNotificationKey.alertActions] as? [AlertAction]) ?? []
            self.presentAlert(title: title, message: message, actions: actions)
        }
    }
    
    private func presentAlert(title: String, message: String? = nil, actions: [AlertAction] = []) {
        let controller = UIAlertController(title: title, message: message, preferredStyle: .alert)
        for action in actions {
            controller.addAction(
                UIAlertAction(title: action.title,
                              style: .default) { _ in self.handleActionType(actionType: action.type) }
            )
        }
        self.windowScene.keyWindow?.rootViewController?.present(controller, animated: true)
    }
    
    private func handleActionType(actionType: ActionType) {
        switch actionType {
        case .routeDescriptorProvider(let routeDescriptorFactory, let style):
            let scene = sceneFactory.retrieveScene(with: routeDescriptorFactory { $0.dismiss(animated: true) })
            self.presentScene(scene: scene, style: style)
        
        case .sceneProvider(let factory, let style):
            let scene = factory { $0.dismiss(animated: true) }
            self.presentScene(scene: scene, style: style)
        
        case .actionExecutor(let action):
            action()
        }
    }
    
    private func presentScene<S: Scene>(scene: S, style: PresentationStyle) {
        guard let rootViewController = self.windowScene.keyWindow?.rootViewController else { return }
        let controller = sceneFactory.createViewController(scene)
        if case .modal(let embedInNavigationController, let detents) = style {
            if embedInNavigationController {
                let navigationController = StylableNavigationController(rootViewController: controller)
                navigationController.sheetPresentationController?.detents = detents ?? []
                rootViewController.present(navigationController, animated: true)
            } else {
                controller.sheetPresentationController?.detents = detents ?? []
                rootViewController.present(controller, animated: true)
            }
        } else {
            rootViewController.present(controller, animated: true)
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
        NotificationCenter.default.post(name: AlertPresenter.showAlertNotification, object: nil, userInfo: userInfo)
    }
}

extension AlertPresenter {
    static let showAlertNotification = Foundation.Notification.Name(rawValue: "brilliance.showAlert")
}
