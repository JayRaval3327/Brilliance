// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// A view to display a form of instruction to the User
/// Typically used to explain usage of an interactive screen
public struct Note: View {

    private let variant: NoteVariant?
    private let title: String
    private let subtitle: String

    /// Creates a new `Note` View
    /// - Parameters:
    ///   - variant: `Optional`. the variant of the note, either `nil` or `.alert`
    ///   - title: The title of the note.
    ///   - subtitle: The subtitle of the note.
    public init(variant: NoteVariant? = nil, title: String, subtitle: String) {
        self.variant = variant
        self.title = title
        self.subtitle = subtitle
    }

    public var body: some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(for: "note", variant: self.variant)) {
            HStack(spacing: 8) {
                VStack(alignment: .leading, spacing: 8) {
                    Text.title(self.title)
                    Text.body(self.subtitle)
                }
            }
            .padding(.top, 19)
            .padding(.bottom, 10)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .frame(maxWidth: .infinity)
    }
}

#if DEBUG
struct Note_Previews: PreviewProvider {
    static var previews: some View {
        Group {
            Note(title: "string", subtitle: "subtitle")
            Note(variant: .alert, title: "string", subtitle: "subtitle")
        }
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
