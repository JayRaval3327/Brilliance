// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// A type to hold the detais of a list-of-client-lists and information about how to present this list.
public struct ClientListSectionPresentable {
    /// A container to hold the lists displayed in a section
    public var clientListSectionDisplayable: ClientListSectionDisplayable
    /// Client list section protocol for building the section in the main client lists page.
    public let builder: any ClientListSectionBuilder

    /// Creates a new `ClientListPresentable`
    /// - Parameters:
    ///   - clientListSectionDisplayable: A container to hold the lists displayed in a section
    ///   - builder: Client list section protocol for building the section in the main client lists page.
    public init(clientListSectionDisplayable: ClientListSectionDisplayable,
                builder: (any ClientListSectionBuilder)) {
        self.clientListSectionDisplayable = clientListSectionDisplayable
        self.builder = builder
    }
}
