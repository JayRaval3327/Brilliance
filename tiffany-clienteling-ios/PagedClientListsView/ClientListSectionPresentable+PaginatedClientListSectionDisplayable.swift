// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import MaisonKit

/// A paged client list section presenter
public struct PaginatedClientListSection: ClientListSectionBuilder {

    private let numberOfItemsPerPage: Int

    /// Creates a paginated client list section with a title and a number of lists per page
    /// - Parameters:
    ///   - numberOfItemsPerPage: the number of items to display for each page
    init(numberOfItemsPerPage: Int) {
        self.numberOfItemsPerPage = numberOfItemsPerPage
    }

    /// creates a `PagedClientListsView` with the client lists
    /// - Parameters:
    ///   - clientLists: The client lists of the section
    ///   - didTapClientList: closure to perform when a client list gets selected
    /// - Returns: a new `View` for the client lists
    public func makeBody(clientLists: [ClientListDisplayable], didTapClientList: @escaping (ListID) -> Void) -> some View {
        PagedClientListsView(clientLists: clientLists, numberOfItemsInGroup: self.numberOfItemsPerPage, presentMemberListScene: didTapClientList)
    }
}

public extension ClientListSectionBuilder where Self == PaginatedClientListSection {
    /// Creates a paginated client list section with a title and a number of lists per page
    /// - Parameters:
    ///   - numberOfItemsPerPage: the number of items to display for each page, the default is 4
    static func paged(numberOfItemsPerPage: Int = 4) -> any ClientListSectionBuilder {
        PaginatedClientListSection(numberOfItemsPerPage: numberOfItemsPerPage)
    }
    
    static var paged: any ClientListSectionBuilder {
        PaginatedClientListSection(numberOfItemsPerPage: 4)
    }
}
