// Copyright © 2023 LVMH. All rights reserved.

public protocol EditClientConfirmationRouter: GenericFormRouter {

    /// Present thank client scene
    /// - Parameter clientID: the client ID
    /// - Parameter onDismiss: a closure to perform for dismissing the scene
    func presentThankYouClient(clientID: String, onDismiss: @escaping () -> Void)
}

final class DefaultEditClientConfirmationRouter: Router<EditClientConfirmationViewController>, EditClientConfirmationRouter, DefaultGenericFormPresenterRouter {

    private enum Labels {
        static let welcomeTitle = MKLocalizedString("clients.edit-client-thank-you.title",
                                                    comment: "The title for thank the client after editing its card. The placeholder is the client name.")
        static let welcomeSubtitle = MKLocalizedString("clients.edit-client-thank-you.subtitle",
                                                       comment: "The subtitle for thank the client after editing its card. The placeholder is the client name.")
        static let instructionTitle = MKLocalizedString("clients.edit-client-thank-you.instruction",
                                                        comment: "The instruction in edit client thank screen. The placeholder is the user name.")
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
