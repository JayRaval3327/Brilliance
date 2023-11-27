// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// An amalgamation of sections to be shown on the client lists screen.
/// `ClientListSection` was the previouse name of `ClientListSections` but has the same meaning.
/// This typealias defined to avoid a breaking change.
@available(*, unavailable, message: "Deprecated on version 0.26.0. `ClientListSection` has been deprecated in favor of `ClientListSections`.")
public typealias ClientListSection = ClientListSections

/// An amalgamation of sections to be shown on the client lists screen.
/// Currently contains:
///  - Personal lists: lists that are created and managed by the CA
///  - All Sections: other list sections
public struct ClientListSections {
    /// The section holding all lists but personal
    public var allSections: [ClientListSectionPresentable]
    /// The section holding all personal lists
    public var personal: ClientListSectionDisplayable

    /// Creates a new `ClientListSection` with the given featured and personal lists
    /// - Parameter personal: the container for all personal lists to be displayed, note that the `presenter` is not being used with personal lists
    /// - Parameter allSections: the collection of all containers for global and featured lists to be displayed
    public init(personal: ClientListSectionDisplayable,
                allSections: [ClientListSectionPresentable]) {
        self.allSections = allSections
        self.personal = personal
    }
}

public extension ClientListSections {
    /// Creates a new `ClientListSection` with the given featured and personal lists
    /// - Parameter featured: the container for all featured lists to be displayed
    /// - Parameter personal: the container for all personal lists to be displayed, note that the `presenter` is not being used with personal lists
    init(featured: ClientListSectionDisplayable, personal: ClientListSectionDisplayable) {
        self.init(personal: personal,
                  allSections: [ClientListSectionPresentable(clientListSectionDisplayable: featured, builder: .featured)])
    }
}
