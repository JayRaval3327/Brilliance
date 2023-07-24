// Copyright © 2023 LVMH. All rights reserved.

import StylableSwiftUI

/// An action to used in Client List sections
public enum ClientListSectionAction {
    /// A simple action
    case action(ContextualAction, variant: String? = nil)
    /// A list of actions to show inside a menu
    case menuActions(localizedTitle: String,
                     imageIdentifier: StylistIdentifier?,
                     actions: [ContextualAction],
                     variant: String? = nil)
}
