// Copyright © 2021 LVMH. All rights reserved.

import Foundation

/// The router for the client search `Scene`
public protocol SearchClientsRouter: ActionScenePresenterRouter {

    /// Presents a scene of client details
    /// - Parameter clientId: The ID of the client whose details we will fetch and display
    func presentClientDetails(clientId: String)

    /// Present the client creation scene
    func presentCreateClient()
}

final class DefaultSearchClientsRouter: Router<SearchClientsViewController>, SearchClientsRouter, DefaultActionScenePresenterRouter {
    func presentClientDetails(clientId: String) {
        let scene = self.factory.retrieveScene(with: Client360RouteDescriptor(clientID: clientId, clientName: nil))
        let controller = self.factory.createViewController(scene)
        self.push(controller)
    }

    func presentCreateClient() {
        let scene = self.factory.retrieveScene(with: CreateClientRouteDescriptor(onDismiss: { [weak self] controller, clientResult in
            controller.dismiss(animated: true) {
                guard let self, let clientResult else { return }
                self.presentClient360(client: clientResult)
            }
        }))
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
}
