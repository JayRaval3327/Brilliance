// Copyright © 2021 LVMH. All rights reserved.

import SwiftUI
import MaisonKitUI
import StylableSwiftUI

public extension ToastViewStyle where Self == DefaultToastViewStyle {
    /// The default "success" toast notification
    static var success: DefaultToastViewStyle {
        return DefaultToastViewStyle(status: .success)
    }

    /// The default "error" toast notification
    static var error: DefaultToastViewStyle {
        return DefaultToastViewStyle(status: .error)
    }

    /// The default "info" toast notification
    static var info: DefaultToastViewStyle {
        return DefaultToastViewStyle(status: .info)
    }
}

/// This is the default implementation of the `ToastViewStyle`. It creates a toast message with some text.
/// This style does not use the image in the configuration.
public struct DefaultToastViewStyle: ToastViewStyle {

    private var toastIcon: ImageSource {
        switch self.status {
        case .error:
            return .styledImage(identifier: "icon-fail")
        case .success:
            return .styledImage(identifier: "icon-success")
        case .info:
            return .styledImage(identifier: "icon-message")
        }
    }

    private var toastVariant: ToastVariant? {
        switch self.status {
        case .error:
            return .fail
        case .success:
            return .success
        case .info:
            return nil
        }
    }

    private let status: Status

    enum Status {
        case info
        case success
        case error
    }

    init(status: Status = .info) {
        self.status = status
    }

    @ViewBuilder
    public func makeBody(configuration: Configuration) -> some View {
        Toast(message: { configuration.title }, variant: self.toastVariant, icon: self.toastIcon)
            .frame(maxWidth: .infinity, alignment: .center)
    }
}
