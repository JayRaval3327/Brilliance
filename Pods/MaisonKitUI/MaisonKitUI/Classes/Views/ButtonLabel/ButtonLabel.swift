// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

public struct ButtonLabel: View {

    /// The title of the `ButtonLabel`.
    private let title: String
    /// `Optional`. The value shown in the badge of the `ButtonLabel`.
    private let tag: String?
    /// A boolean value indicating with a `SpinnerView` that the tap initiated by the user is being processed.
    private let isLoading: Bool
    /// A closure that gets executed on tap of the button
    let onTap: () -> Void
    /// The variant of the `ButtonLabel`.
    let variant: ButtonLabelVariant?

    /// Creates a `ButtonLabel` view.
    /// - Parameters:
    ///   - title: The title of the `ButtonLabel`.
    ///   - tag: `Optional`. The value shown in the tag of the `ButtonLabel`.
    ///   - isLoading: A boolean value indicating with a `SpinnerView` that the tap initiated by the user is being processed.
    ///   - onTap: A closure that gets executed on tap of the button.
    ///   - variant: The variant of the `ButtonLabel`.
    public init(title: String,
                tag: String? = nil,
                isLoading: Bool = false,
                onTap: @escaping () -> Void,
                variant: ButtonLabelVariant? = nil) {
        self.title = title
        self.tag = tag
        self.isLoading = isLoading
        self.onTap = onTap
        self.variant = variant
    }

    public var buttonLabel: some View {
        HStack {
            if let tag = self.tag {
                Tag(title: tag).tagStyle(.secondary).hidden()
                Text.title(self.title)
                    .frame(maxWidth: .infinity, alignment: .center)
                Tag(title: tag).tagStyle(.secondary)
            } else {
                Text.title(self.title)
                    .frame(maxWidth: .infinity, alignment: .center)
            }
            if self.isLoading {
                SpinnerView()
                    .frame(width: 18, height: 18)
            }
        }
        .padding(17)
        .style("background")
    }

    public var body: some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(for: "button-label",
                                                            variant: self.variant)) {
            Button(action: self.onTap,
                   label: { self.buttonLabel })
        }
    }

    #if DEBUG
    struct ButtonLabel_Previews: PreviewProvider {
        static var previews: some View {
            Group {
                ButtonLabel(title: "ButtonLabel", tag: nil, isLoading: false, onTap: {}, variant: nil)
                    .previewDisplayName("ButtonLabel")
                ButtonLabel(title: "ButtonLabel", tag: "Badge", isLoading: true, onTap: {}, variant: nil)
                    .previewDisplayName("ButtonLabel loading plus tag")
                ButtonLabel(title: "ButtonLabel", tag: "tag", isLoading: false, onTap: {}, variant: nil)
                    .previewDisplayName("ButtonLabel with Badge")
                ButtonLabel(title: "ButtonLabel", tag: "Badge", isLoading: false, onTap: {}, variant: .highlighted)
                    .previewDisplayName("ButtonLabel Highlighted")
                ButtonLabel(title: "ButtonLabel", tag: "Badge", isLoading: false, onTap: {}, variant: .disabled)
                    .previewDisplayName("ButtonLabel disabled")
            }
            .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
        }
    }
    #endif
}
