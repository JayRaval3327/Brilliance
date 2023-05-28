// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

public struct Toast: View {

    /// The Toast's inner message.
    let message: String

    /// Optional. A variant to apply to the toast.
    let variant: ToastVariant?

    /// Optional. The icon you want at the begining of the Toast.
    let icon: ImageSource?

    /// Create a new `Toast` View with a message and an optional variant
    /// - Parameters:
    ///   - message: The Toast's inner message.
    ///   - icon: Optional. The image you want before the message.
    ///   - variant: Optional. A variant to apply to the toast.
    public init(message: String, icon: ImageSource? = nil, variant: ToastVariant? = nil) {
        self.message = message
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
                Text(self.message).style("title")
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(.vertical, 16)
            .padding(.horizontal, 20)
            .style("background")
        }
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
#endif
