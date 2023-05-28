// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// A container to hold the lists displayed in a section as well as the presenter for that section
public struct ClientListSectionDisplayable: Identifiable {
    public let id = UUID()
    /// The title of the section
    public let title: String
    /// Available actions related to this section
    public let actions: [ClientListSectionAction]
    /// The lists of clients that this section holds
    public var clientLists: [ClientListDisplayable]
    /// The type of list this is. This is a human-readable value, usually used for reporting and analytics.
    public let listTypeIdentifier: String

    /// creates a new `ClientListSectionDisplayable` with given client lists and with a presenter
    /// - Parameters:
    ///   - title: the title of the section
    ///   - actions: Available actions related to this section
    ///   - listTypeIdentifier: The type of list this is. This is a human-readable value, usually used for reporting and analytics.
    ///   - clientLists: the array of client lists that will be shown in this client list
    public init(title: String,
                actions: [ClientListSectionAction] = [],
                listTypeIdentifier: String,
                clientLists: [ClientListDisplayable]) {
        self.title = title
        self.actions = actions
        self.clientLists = clientLists
        self.listTypeIdentifier = listTypeIdentifier
    }
}
