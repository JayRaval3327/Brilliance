// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI

/// Client List section protocol for building the section in the main client lists page.
public protocol ClientListSectionBuilder {

    associatedtype Body: View

    /// provides a `View` for the section
    /// - Parameters:
    ///   - clientLists: the client lists to display in the section.
    ///   - didTapClientList: a closure to be executed when a client list is selected
    /// - Returns: the `View` to display the array of client lists
    @ViewBuilder func makeBody(clientLists: [ClientListDisplayable],
                               didTapClientList: @escaping (ListID) -> Void) -> Body
}
