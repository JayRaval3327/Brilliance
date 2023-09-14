// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI

public extension View {
    /// Conditionally add a placeholder redaction to the view
    /// - Parameters:
    ///   - redact: `true` if view has to be reducted as placeholder
    /// - Returns: this view, modified as requested
    func redacted(_ redact: Bool = true) -> some View {
        return self.redacted(reason: redact ? .placeholder : RedactionReasons())
            .allowsHitTesting(!redact)
    }

    /// Handle nil identifiers
    /// - Parameter value: accessibilityIdentifier
    /// - Returns: this view, modified as requested
    @ViewBuilder
    func mk_accessibilityIdentifier(_ value: String?) -> some View {
        if let value {
            self.accessibilityIdentifier(value)
        } else {
            self
        }
    }
}
