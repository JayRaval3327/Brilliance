// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

public struct Toast<Message: View>: View {

    /// The Toast's inner message.
    let message: Message
    /// Optional. A variant to apply to the toast.
    let variant: ToastVariant?
    /// Optional. The icon you want at the begining of the Toast.
    let icon: ImageSource?

    /// Creates a new `Toast` with a custom message, variant and icon.
    /// - Parameters:
    ///   - message: The view to show as the message of the toast
    ///   - variant: Optional. A variant to apply to the toast.
    ///   - icon: Optional. The image you want before the message.
    public init(@ViewBuilder message: () -> Message,
                variant: ToastVariant? = nil,
                icon: ImageSource? = nil) {
        self.message = message()
        self.variant = variant
        self.icon = icon
    }

    public var body: some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(for: "toast", variant: self.variant)) {
            HStack(alignment: .top, spacing: 5) {
                if let icon {
                    MaisonKitImage(source: icon)
                        .frame(width: 20, height: 20)
                }
                self.message
            }
            .padding(.vertical, 16)
            .padding(.horizontal, 20)
            .style("background")
        }
    }
}

public extension Toast where Message == DefaultToastMessage {

    /// Create a new `Toast` View with a message and an optional variant
    /// - Parameters:
    ///   - message: The Toast's inner message.
    ///   - icon: Optional. The image you want before the message.
    ///   - variant: Optional. A variant to apply to the toast.
    init(message: String, icon: ImageSource? = nil, variant: ToastVariant? = nil) {
        self.message = DefaultToastMessage(message: message)
        self.variant = variant
        self.icon = icon
    }
}

#if DEBUG
struct Toast_Previews: PreviewProvider {
    static var previews: some View {
        VStack(spacing: 70) {
            Toast(message: "default simple", variant: nil)
            Toast(message: "default an interesting multiple liner message that span accross space and time", variant: nil)
        }
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}

struct SuccessToast_Previews: PreviewProvider {
    static var previews: some View {
        VStack(spacing: 70) {
            Toast(
                message: "success simple",
                icon: .system(name: "star"),
                variant: .success)
            Toast(
                message: "success an interesting multiple liner message that span accross space and time",
                icon: .system(name: "star"),
                variant: .success)
        }
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}

struct FailToast_Previews: PreviewProvider {
    static var previews: some View {
        VStack(spacing: 70) {
            Toast(message: "failure simple", variant: .fail)
            Toast(message: "failure an interesting multiple liner message that span accross space and time", variant: .fail)
        }
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}

struct CustomToast_Previews: PreviewProvider {
    static var previews: some View {
        VStack(spacing: 70) {
            Toast(message: { Text("failure simple").foregroundStyle(.red) }, variant: .fail)
            Toast(message: { Text("failure an interesting multiple liner message that span accross space and time").foregroundStyle(.red) }, variant: .success)
        }
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
