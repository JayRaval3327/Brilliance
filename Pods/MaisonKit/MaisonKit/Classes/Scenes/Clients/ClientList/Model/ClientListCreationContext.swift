// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// The context of the creation of the client list
public enum ClientListCreationContext {
    /// the classic approach, only the name and members
    case `static`(listName: String, listMembersIds: [String])
    /// the creation of the client list by some specific criterias.
    case dynamic(data: AnyFormData)
}
