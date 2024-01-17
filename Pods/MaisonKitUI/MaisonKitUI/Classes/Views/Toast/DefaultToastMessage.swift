// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI

/// The default view to show in a toast message when the title is a string
public struct DefaultToastMessage: View {

    private let message: String

    /// Creates a new `DefaultToastMessage`
    /// - Parameter message: the string to show in the toast
    public init(message: String) {
        self.message = message
    }

    public var body: some View {
        Text.title(self.message).fixedSize(horizontal: false, vertical: true)
    }
}
