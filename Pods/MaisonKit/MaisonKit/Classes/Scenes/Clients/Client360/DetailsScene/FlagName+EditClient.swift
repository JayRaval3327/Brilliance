// Copyright © 2022 LVMH. All rights reserved.

import Foundation

public extension FlagName {
    /// A feature flag that controls whether or not editing a client is enabled
    static let editClient: FlagName = "editClient"
    /// A feature flag that controls whether the edit form feature will support the simple generic form or the form wizard
    static let editClientWizard: FlagName = "editClientWizard"
}
