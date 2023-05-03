// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI

/// A carousel client list section presenter
public struct FeaturedClientListSection: ClientListSectionPresentable {

    /// Creates a new `FeaturedClientListSection`
    public init() { }

    /// creates a `FeaturedClientListsView` with the client lists in form of a carousel
    /// - Parameters:
    ///   - clientLists: The client lists of the section
    ///   - didTapClientList: closure to perform when a client list gets selected
    /// - Returns: a new `View` for the client lists
    public func makeBody(clientLists: [ClientListDisplayable], didTapClientList: @escaping (ListID) -> Void) -> any View {
        FeaturedClientListsView(clientLists: clientLists, presentMemberListScene: didTapClientList)
    }
}

public extension ClientListSectionPresentable where Self == FeaturedClientListSection {
    /// A static variable that returns a section presenter that displays the client lists in a carousel
    /// - Returns: section presenter that displays the client lists in a carousel
    static var featured: ClientListSectionPresentable {
        FeaturedClientListSection()
    }
}
