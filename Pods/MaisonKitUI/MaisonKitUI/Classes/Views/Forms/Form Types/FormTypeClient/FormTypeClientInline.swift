// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

public struct FormTypeClientInline: View {

    private let showSelectionOption: Bool
    private let title: String
    private let leadingViews: [any View]?
    private let info: [InfoData]
    private let trailingViews: [any View]?
    private let trailingIcon: ImageSource?
    private let variant: FormTypeState?
    private let onTap: () -> Void

    /// Creates new `FormTypeClientInline`
    /// - Parameters:
    ///   - showSelectionOption: decide to show selction icon on the leading or no.
    ///   - title: Show the clinet name
    ///   - leadingView: The view will be displayed after the title it can be `Tag.mine` for example.
    ///   - info: The information about the clinet
    ///   - trailingViews: The view(s) will be added at the trailing edge. It's recommended to  be `Tag`s but you can add `any View`.
    ///   - trailingIcon: The icon will be displayed in the trailing of the view
    ///   - variant: A variant to show the different states of the client.
    public init(showSelectionOption: Bool = true,
                title: String,
                leadingView: (any View)? = nil,
                info: [InfoData],
                trailingViews: [any View]? = nil,
                trailingIcon: ImageSource? = nil,
                variant: FormTypeState? = nil,
                onTap: @escaping () -> Void) {
        self.showSelectionOption = showSelectionOption
        self.title = title
        self.leadingViews = leadingView.map { [$0] }
        self.info = info
        self.trailingViews = trailingViews
        self.trailingIcon = trailingIcon
        self.variant = variant
        self.onTap = onTap
    }

    /// Creates new `FormTypeClientInline`
    /// - Parameters:
    ///   - showSelectionOption: decide to show selction icon on the leading or no.
    ///   - title: Show the clinet name
    ///   - leadingViews: The view(s) will be displayed after the title it can be `Tag.mine` for example.
    ///   - info: The information about the clinet
    ///   - trailingViews: The view(s) will be added at the trailing edge. It's recommended to  be `Tag`s but you can add `any View`.
    ///   - trailingIcon: The icon will be displayed in the trailing of the view
    ///   - variant: A variant to show the different states of the client.
    public init(showSelectionOption: Bool = true,
                title: String,
                leadingViews: [any View],
                info: [InfoData],
                trailingViews: [any View]? = nil,
                trailingIcon: ImageSource? = nil,
                variant: FormTypeState? = nil,
                onTap: @escaping () -> Void) {
        self.showSelectionOption = showSelectionOption
        self.title = title
        self.leadingViews = leadingViews
        self.info = info
        self.trailingViews = trailingViews
        self.trailingIcon = trailingIcon
        self.variant = variant
        self.onTap = onTap
    }

    public var body: some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(for: "form-type-client-inline", variant: self.variant)) {
            FormTypeClientLabel(showSelectionOption: self.showSelectionOption,
                                title: self.title,
                                leadingViews: self.leadingViews,
                                info: self.info,
                                trailingViews: self.trailingViews,
                                trailingIcon: self.trailingIcon,
                                variant: self.variant,
                                onTap: self.onTap)
            .padding(.vertical, 6)
        }
        .accessibilityIdentifier("client_row_\(self.title)")
    }
}

#if DEBUG
struct FormTypeClientInline_Previews: PreviewProvider {
    static var previews: some View {
        VStack {
            FormTypeClientInline(showSelectionOption: false,
                                 title: "Title",
                                 leadingViews: [Tag(title: "Tag"), Tag.mine],
                                 info: [.init(label: "label: ", value: "value"),
                                        .init(label: "label: ", value: "value")],
                                 trailingViews: [Tag(title: "first").tagStyle(.tertiary),
                                                 Tag(title: "Second").tagStyle(.tertiary)],
                                 trailingIcon: .styledImage(identifier: "icon-check"),
                                 variant: .selected,
                                 onTap: {})
            FormTypeClientInline(title: "Title",
                                 leadingView: Tag(title: "Tag"),
                                 info: [.init(label: "label: ", value: "value"),
                                        .init(label: "label: ", value: "value")],
                                 trailingViews: [Tag(title: "first").tagStyle(.tertiary),
                                                 Tag(title: "Second").tagStyle(.tertiary)],
                                 trailingIcon: .styledImage(identifier: "icon-check"),
                                 variant: .selected,
                                 onTap: {})
            FormTypeClientInline(title: "Title with too long subject",
                                 leadingView: Tag.mine,
                                 info: [.init(label: "label: ", value: "value"),
                                        .init(label: "label: ", value: "value")],
                                 trailingViews: [Tag(title: "first").tagStyle(.tertiary),
                                                 Tag(title: "Second").tagStyle(.tertiary)],
                                 trailingIcon: .system(name: "star"),
                                 variant: .selected,
                                 onTap: {})
            FormTypeClientInline(title: "Title with too long subject",
                                 info: [.init(label: "label: ", value: "value"),
                                        .init(label: "label: ", value: "value")],
                                 trailingViews: [Tag(title: "first").tagStyle(.tertiary),
                                                 Tag(title: "Second").tagStyle(.tertiary)],
                                 variant: .disabled,
                                 onTap: {})

        }
        .padding(8)
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
