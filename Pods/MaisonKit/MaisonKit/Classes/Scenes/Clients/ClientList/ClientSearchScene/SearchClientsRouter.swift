// Copyright © 2021 LVMH. All rights reserved.

import Foundation

/// The router for the client search `Scene`
public protocol SearchClientsRouter: ActionScenePresenterRouter {

    /// Presents a scene of client details
    /// - Parameter clientId: The ID of the client whose details we will fetch and display
    func presentClientDetails(clientId: String)

    /// Present the client creation scene
    /// - Parameter formParameters: A set of parameters used to customise the data that is requested for the client form
    func presentCreateClient(formParameters: AnyFormData?)

    /// Present DCM options for creating a client. Only used if the feature flag `.dcmOptions` is enabled.
    /// - Parameter onDone: a closure to invoke when the DCM options form is submitted.
    func presentDCMOptionsSelection(onDone: @escaping (AnyFormData) -> Void)
}

final class DefaultSearchClientsRouter: Router<SearchClientsViewController>, SearchClientsRouter, DefaultActionScenePresenterRouter {
    func presentClientDetails(clientId: String) {
        let scene = self.factory.retrieveScene(with: Client360RouteDescriptor(clientID: clientId, clientName: nil))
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

        let clientDetailsScene = self.factory.retrieveScene(with: Client360DetailsRouteDescriptor(clientId: client.clientID,
                                                                                                  clientName: nil))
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
