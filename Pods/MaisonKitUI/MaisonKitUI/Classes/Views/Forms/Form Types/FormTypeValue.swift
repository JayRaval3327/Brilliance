// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI

/// A form type for presenting a value in a form.
public struct FormTypeValue<Trailing: View>: View {

    private var title: String
    private let subtitle: String?
    private let trailingView: Trailing?
    private let icon: ImageSource?

    /// Creates a new `FormTypeValue` with the given parameters.
    /// - Parameters:
    ///   - title: A title to display on the leading of the field
    ///   - subtitle: Optional. A subtitle to display on the trailing edge of the field.
    ///   - trailingView: A view to be displayed on the trailing end of the title row.
    ///   - icon: Optional. The source of an image to display as an icon on the trailing edge of the view.
    public init(title: String,
                subtitle: String? = nil,
                @ViewBuilder trailingView: () -> Trailing,
                icon: ImageSource? = nil) {
        self.title = title
        self.subtitle = subtitle
        self.trailingView = trailingView()
        self.icon = icon
    }

    private var titleText: String {
        return self.title.isEmpty ? " " : self.title
    }

    public var body: some View {
        StylableGroup("form-type-value") {
            HStack(alignment: .top) {
                HStack(alignment: .firstTextBaseline) {
                    Text.title(self.titleText)
                    Spacer()
                    if let subtitle {
                        Text.subtitle(subtitle)
                    }
                }
                self.trailingView?.eraseToAnyView()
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

public extension FormTypeValue where Trailing == Never {
    /// Creates a new `FormTypeValue` with the given parameters.
    /// - Parameters:
    ///   - title: A title to display on the leading of the field
    ///   - subtitle: Optional. A subtitle to display on the trailing edge of the field.
    ///   - icon: Optional. The source of an image to display as an icon on the trailing edge of the view.
    init(title: String,
         subtitle: String? = nil,
         icon: ImageSource? = nil) {
        self.title = title
        self.subtitle = subtitle
        self.trailingView = nil
        self.icon = icon
    }
}

public extension FormTypeValue where Trailing == Tag? {
    /// Creates a new `FormTypeValue` with the given parameters.
    /// - Parameters:
    ///   - title: A title to display on the leading of the field
    ///   - subtitle: Optional. A subtitle to display on the trailing edge of the field.
    ///   - tag: Optional. A text to show as a `Tag` component in the trailing edge of the title.
    ///   - icon: Optional. The source of an image to display as an icon on the trailing edge of the view.
    init(title: String,
         subtitle: String? = nil,
         tag: String? = nil,
         icon: ImageSource? = nil) {
        self.init(title: title,
                  subtitle: subtitle,
                  trailingView: { tag.map { Tag(title: $0) } },
                  icon: icon)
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
                          trailingView: { Tag(title: "tag") },
                          icon: .system(name: "star"))
            FormTypeValue(title: "This is some text and it is long and so it should be on many lines")
        }
        .padding()
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
