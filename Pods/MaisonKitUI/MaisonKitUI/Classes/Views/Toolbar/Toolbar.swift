// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// The Toolbar is the master view that contains other views and ToolbarButtons
public struct Toolbar<Content: View>: View {
    private let content: Content
    private let variant: ToolbarVariant?

    /// Creates a new `Toolbar` with the given content
    /// - Parameter content: The view to display in the `Toolbar`
    /// - Parameter variant: The variant of the `Toolbar`
    public init(@ViewBuilder content: () -> Content, variant: ToolbarVariant? = nil) {
        self.content = content()
        self.variant = variant
    }

    public var body: some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(for: "toolbar", variant: self.variant)) {
            self.content
        }
    }
}

#if DEBUG
struct Toolbar_Previews: PreviewProvider {
    static var previews: some View {
        VStack {
            Toolbar(content: {
                HStack {
                    Text("text").style("title")
                    Spacer()
                    ToolbarButton(title: "title", icon: nil, badge: "1", onTap: {})
                }
                .padding(.horizontal, 16)
            }, variant: .search)
        }.inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
