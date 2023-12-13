// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI

/// A form type for presenting a link in a form.
public struct FormTypeLink: View {

    private var title: String
    private let subtitle: String?
    private let icon: ImageSource?
    private let onTap: () -> Void

    /// Creates a new `FormTypeLink` with the given parameters.
    /// - Parameters:
    ///   - title: A title to display on the leading of the field
    ///   - subtitle: Optional. A subtitle to display on the trailing edge of the field.
    ///   - icon: Optional. The source of an image to display as an icon on the trailing edge of the view.
    ///   - onTap: a closure to invoke when the button is tapped.
    public init(title: String,
                subtitle: String? = nil,
                icon: ImageSource? = nil,
                onTap: @escaping () -> Void) {
        self.title = title.isEmpty ? " " : title
        self.subtitle = subtitle
        self.icon = icon
        self.onTap = onTap
    }

    public var body: some View {
        Button(action: self.onTap) {
            StylableGroup("form-type-link") {
                HStack(alignment: .top) {
                    HStack(alignment: .firstTextBaseline) {
                        Text.title(self.title)
                        Spacer()
                        if let subtitle {
                            Text.subtitle(subtitle)
                        }
                    }
                    if let icon {
                        MaisonKitImage(source: icon)
                            .frame(width: 20, height: 20)
                    }
                }
                .fixedSize(horizontal: false, vertical: true)
                .padding(.vertical, 7)
                .style("background")
            }
        }
    }
}

#if DEBUG
struct FormTypeLink_Previews: PreviewProvider {
    static var previews: some View {
        VStack {
            FormTypeLink(title: "Label",
                         onTap: { })
            FormTypeLink(title: "Label",
                         subtitle: "Subtitle",
                         onTap: { })
            FormTypeLink(title: "This is some text and it is long and so it should be on many lines",
                          subtitle: "Subtitle",
                          icon: .system(name: "star"),
                         onTap: { })
            FormTypeLink(title: "This is some text and it is long and so it should be on many lines",
                         onTap: { })
        }
        .padding()
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
