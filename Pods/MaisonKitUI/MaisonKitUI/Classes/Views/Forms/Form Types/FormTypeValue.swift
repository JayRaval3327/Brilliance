// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI

/// A form type for presenting a text in a form.
public struct FormTypeValue: View {

    private var title: String
    private let subtitle: String?
    private let icon: ImageSource?

    /// Creates a new `FormTypeValue` with the given parameters.
    /// - Parameters:
    ///   - title: A title to display on the leading of the field
    ///   - subtitle: Optional. A subtitle to display on the trailing edge of the field.
    ///   - icon: Optional. The source of an image to display as an icon on the trailing edge of the view.
    public init(title: String,
                subtitle: String? = nil,
                icon: ImageSource? = nil) {
        self.title = title.isEmpty ? " " : title
        self.subtitle = subtitle
        self.icon = icon
    }

    public var body: some View {
        StylableGroup("form-type-text") {
            HStack(alignment: .top) {
                HStack(alignment: .firstTextBaseline) {
                    Text(self.title)
                    Spacer()
                    if let subtitle {
                        Text(subtitle)
                            .style("subtitle")
                    }
                }
                if let icon {
                    MaisonKitImage(source: icon)
                        .frame(width: 20, height: 20)
                }
            }
            .fixedSize(horizontal: false, vertical: true)
            .style("background")
        }
    }
}

#if DEBUG
struct FormTypeValue_Previews: PreviewProvider {
    static var previews: some View {
        VStack {
            FormTypeValue(title: "Label")
            FormTypeValue(title: "")
            FormTypeValue(title: "Label", subtitle: "Subtitle")
            FormTypeValue(title: "This is some text and it is long and so it should be on many lines",
                          subtitle: "Subtitle",
                          icon: .system(name: "star"))
            FormTypeValue(title: "This is some text and it is long and so it should be on many lines")
        }
        .padding()
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
