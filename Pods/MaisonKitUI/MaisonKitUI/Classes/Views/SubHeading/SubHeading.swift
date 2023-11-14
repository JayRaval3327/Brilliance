// Copyright © 2022 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

public struct SubHeading: View {

    /// The SubHeading's title. This will be styled with a `title` style.
    public let title: String

    /// Optional. A variant to apply to the SubHeading.
    public let variant: SubHeadingVariant?

    /// Creates a new `SubHeading` with the given title and variant.
    /// - Parameters:
    ///   - title: The SubHeading's title. This will be styled with a `title` style.
    ///   - variant: Optional. A variant to apply to the SubHeading.
    public init(title: String, variant: SubHeadingVariant? = nil) {
        self.title = title
        self.variant = variant
    }

    public var body: some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(for: "subheading", variant: self.variant)) {
            Text.title(self.title)
                .padding(.top, 13)
                .padding(.bottom, 10)
                .frame(maxWidth: .infinity, alignment: .leading)
                .style("background")
        }
        .padding(.horizontal)
    }
}

#if DEBUG
struct SubHeading_Previews: PreviewProvider {
    static var previews: some View {
        VStack {
            SubHeading(title: "Title")
            SubHeading(title: "Title", variant: .error)
        }
        .padding()
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
