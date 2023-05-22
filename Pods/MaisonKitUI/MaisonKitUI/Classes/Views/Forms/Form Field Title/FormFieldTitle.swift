// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

public struct FormFieldTitle: View {

    /// The SubHeading's title. This will be styled with a `title` style.
    public let title: String?

    /// Used to show or hide the required indicator
    public let showRequiredIndicator: Bool

    /// Component  to show additional information, or additional context to the user
    /// It can be a Tag, Image, info ...
    public let trailingView: (any View)?

    /// Create new form field title
    /// - Parameters:
    ///   - title: The form title. This will be styled with a `title` style.
    ///   - showRequiredIndicator: used to show or hide the required indicator
    ///   - trailingView: Component  to show additional information, or additional context to the user. It can be a Tag, Image, info ...
    public init(title: String? = nil,
                showRequiredIndicator: Bool,
                trailingView: (any View)? = nil) {
        self.title = title
        self.showRequiredIndicator = showRequiredIndicator
        self.trailingView = trailingView
    }

    /// Create new form field title
    /// - Parameters:
    ///   - title: The form title. This will be styled with a `title` style.
    ///   - showRequiredIndicator: used to show or hide the required indicator
    ///   - tag: The title of the tag of style secondary will be added to the trailing view
    public init(title: String? = nil,
                showRequiredIndicator: Bool,
                tag: String) {
        self.title = title
        self.showRequiredIndicator = showRequiredIndicator
        self.trailingView = Tag(title: tag)
            .tagStyle(.secondary)
    }

    public var body: some View {
        StylableGroup("form-field-title") {
            HStack(spacing: 2) {
                if let title {
                    Text(title)
                        .style("title")
                }
                if self.showRequiredIndicator {
                    RequiredFieldIndicator()
                }

                Spacer()
                if let trailingView {
                    trailingView.eraseToAnyView()
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}

#if DEBUG
struct FormFieldTitle_Previews: PreviewProvider {
    static var previews: some View {
        VStack {
            FormFieldTitle(title: nil, showRequiredIndicator: true, trailingView: Tag(title: "tag", variant: .highlighted))
            FormFieldTitle(title: "label", showRequiredIndicator: false)
            FormFieldTitle(title: "label", showRequiredIndicator: true)
            FormFieldTitle(title: "label", showRequiredIndicator: true, trailingView: Tag(title: "tag", variant: .highlighted))
            FormFieldTitle(title: "label", showRequiredIndicator: true, trailingView: Tag(title: "tag").tagStyle(.secondary))
            FormFieldTitle(title: "Title", showRequiredIndicator: false, tag: "Tag title")
        }.fixedSize()
            .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
