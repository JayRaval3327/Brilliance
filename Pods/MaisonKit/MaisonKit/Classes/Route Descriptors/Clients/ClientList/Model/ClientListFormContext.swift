// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// A context for the type of the client list. Client lists are one of these types.
/// This type is then used when we want to edit or create a client list and we need to decide how to
/// fetch the information for the form that creates the client list.
public enum ClientListFormContext {
    /// This is a client list that is created with a list of clients
    /// When a client list is static, the only available fields are the list of clients and the list name,
    case `static`
    /// This is a client list that is created with a set of criteria.
    /// When a cleint list is dynamic, the fields are requested from an adapter and displayed as a form.
    case dynamic
}
