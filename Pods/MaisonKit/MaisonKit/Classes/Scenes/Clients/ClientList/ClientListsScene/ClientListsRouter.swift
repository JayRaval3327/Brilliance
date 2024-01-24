// Copyright © 2021 LVMH. All rights reserved.

import Foundation

/// The router for the client lists `Scene`
public protocol ClientListsRouter: ActionScenePresenterRouter {
    /// Pushes the view controller for the client lists members given a particular list ID onto the navigation stack
    /// - Parameters:
    ///   - listId: the client list ID
    ///   - sectionID: The ID for the section the client list is inside of. optional.
    ///   - listType: a list type. This is a human readable component usually used for analytics and reporting. An example value of this would be "personal" or "featured".
    func presentMemberList(listId: String, sectionID: String?, listType: String)

    /// Present the client creation scene
    /// - Parameter formParameters: A set of parameters used to customise the data that is requested for the client form
    func presentCreateClient(formParameters: AnyFormData?)

    /// Present DCM options for creating a client. Only used if the feature flag `.dcmOptions` is enabled.
    /// - Parameter onDone: a closure to invoke when the DCM options form is submitted.
    func presentDCMOptionsSelection(onDone: @escaping (AnyFormData) -> Void)
}

/// Default implementation of the `ClientListsRouter`
final class DefaultClientListsRouter: Router<ClientListsViewController>, ClientListsRouter, DefaultActionScenePresenterRouter {

    func presentMemberList(listId: String, sectionID: String?, listType: String) {
        let scene = self.factory.retrieveScene(with: MemberListRouteDescriptor(listId: listId, listType: listType, sectionID: sectionID, onDeleted: { controller in
            controller.navigationController?.popViewController(animated: true)
        }))
        let controller = self.factory.createViewController(scene)
        self.push(controller)
    }

    func presentCreateClient(formParameters: AnyFormData?) {
        let scene = self.factory.retrieveScene(with: CreateClientRouteDescriptor(onDismiss: { [weak self] controller, clientResult in
            controller.dismiss(animated: true) {
                guard let self, let clientResult else { return }
                self.presentClient360(client: clientResult)
            }
        }, formParameters: formParameters))
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, embedInNavigationController: false)
    }

    private func presentClient360(client: CreateClientResult) {
        let client360Scene = self.factory.retrieveScene(with: Client360RouteDescriptor(clientID: client.clientID))
        let client360Controller = self.factory.createViewController(client360Scene)
        self.push(client360Controller)

        let clientDetailsScene = self.factory.retrieveScene(with: Client360DetailsRouteDescriptor(clientId: client.clientID, clientName: nil))
        let clientDetailsController = self.factory.createViewController(clientDetailsScene)
        self.push(clientDetailsController)
    }

    func presentDCMOptionsSelection(onDone: @escaping (AnyFormData) -> Void) {
        let scene = self.factory.retrieveScene(with: DCMOptionsRouteDescriptor(onCancel: { controller in
            controller.dismiss(animated: true)
        }, onDone: { formData, controller in
            controller.dismiss(animated: true) {
                onDone(formData)
            }
        }))
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, embedInNavigationController: false)
    }
}
