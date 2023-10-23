// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// The router for the client create `Scene`
public protocol CreateClientRouter {

    /// Present welcome client scene
    /// - Parameter clientID: the new client ID
    /// - Parameter onDismiss: a closure to perform for dismissing the scene
    func presentThankYouClient(clientID: String, onDismiss: @escaping () -> Void)
}

/// Default implementation of the `CreateClientRouter`
final class DefaultCreateClientRouter: Router<CreateClientViewController>, CreateClientRouter {

    private enum Labels {
        static let welcomeTitle = MKLocalizedString("clients.welcome-client.welcome.title",
                                                    comment: "The title for welcome the new client. The placeholder is the client name.")
        static let welcomeSubtitle = MKLocalizedString("clients.welcome-client.welcome.subtitle",
                                                       comment: "The subtitle for welcome the new client. The placeholder is the client name.")
        static let instructionTitle = MKLocalizedString("clients.welcome-client.instruction",
                                                        comment: "The instruction in welcome client screen. The placeholder is the user name.")
    }

    func presentThankYouClient(clientID: String, onDismiss: @escaping () -> Void) {
        let scene = self.factory.retrieveScene(with: EditClientThankYouRouteDescriptor(
            clientID: clientID,
            welcomeTitle: Labels.welcomeTitle,
            welcomeSubtitle: Labels.welcomeSubtitle,
            instructionTitle: Labels.instructionTitle,
            onDismiss: onDismiss))
        let controller = self.factory.createViewController(scene)
        self.push(controller)
    }
}
