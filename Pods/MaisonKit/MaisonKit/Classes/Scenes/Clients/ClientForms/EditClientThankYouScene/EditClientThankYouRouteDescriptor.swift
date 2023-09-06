//  Copyright © 2023 LVMH. All rights reserved.

/// The route descriptor for the presentation of the welcome new client screen.
public struct EditClientThankYouRouteDescriptor: RouteDescriptor {
    public static let identifier: Identifier = "EditClientThankRouteDescriptor"

    /// The client ID
    public let clientID: String
    /// The instruction page title. This string can contain the client name as a placeholder.
    public let welcomeTitle: String
    /// The instruction page subtitle. This string can contain the client name as a placeholder.
    public let welcomeSubtitle: String
    /// The instruction title. This string can contain the user name as a placeholder.
    public let instructionTitle: String
    /// A closure for how to dismiss the screen
    public let onDismiss: () -> Void

    /// Creates a new `EditClientThankRouteDescriptor`
    /// - Parameters:
    ///   - clientID: The client ID
    ///   - welcomeTitle: The instruction page title. This string can contain the client name as a placeholder.
    ///   - welcomeSubtitle: The instruction page subtitle. This string can contain the client name as a placeholder.
    ///   - instructionTitle: The instruction title. This string can contain the user name as a placeholder.
    ///   - onDismiss: A closure for how to dismiss the screen
    init(clientID: String,
         welcomeTitle: String,
         welcomeSubtitle: String,
         instructionTitle: String,
         onDismiss: @escaping () -> Void) {
        self.clientID = clientID
        self.welcomeTitle = welcomeTitle
        self.welcomeSubtitle = welcomeSubtitle
        self.instructionTitle = instructionTitle
        self.onDismiss = onDismiss
    }
}
