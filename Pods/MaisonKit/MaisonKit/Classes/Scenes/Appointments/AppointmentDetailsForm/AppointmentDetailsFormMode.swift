// Copyright © 2023 LVMH. All rights reserved.

import Foundation

enum AppointmentDetailsFormMode {
    case read(shouldAllowClient360Navigation: Bool)
    case edit(didCancel: () -> Void, onDismiss: () -> Void)
}

extension AppointmentDetailsFormMode {

    var isReadOnly: Bool {
        switch self {
        case .read:
            return true
        case .edit:
            return false
        }
    }

    var shouldAllowClient360Navigation: Bool {
        switch self {
        case .read(let shouldAllowClient360Navigation):
            return shouldAllowClient360Navigation
        case .edit:
            return false
        }
    }

    var didCancel: (() -> Void)? {
        switch self {
        case .read:
            return nil
        case .edit(let didCancel, _):
            return didCancel
        }
    }

    var onDismiss: (() -> Void)? {
        switch self {
        case .read:
            return nil
        case .edit(_, let onDismiss):
            return onDismiss
        }
    }
}
