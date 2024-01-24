// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// An information view that can display text, an image or whitespace next to a text value.
public struct Info: View {

    @Environment(\.infoStyle) private var style

    fileprivate enum Constants {
        static let iconSize = CGSize(width: 16, height: 16)
    }

    private let label: String?
    private let value: String?
    private let icon: ImageSource?
    private let variant: InfoVariant?
    private let alignment: HorizontalAlignment?

    /// Creates a new `Info` view with a label and value.
    /// - Parameters:
    ///   - label: The title to display on the leading edge of the component.
    ///   - value: The value to display on the trailign edge of the component.
    ///   - variant: Optional. A variant to use to style this component. MaisonKitUI ships with defaults of `error` and `highlighted`.
    ///   - alignment: Optional. The alignment that defines the position of the whitespace of the component. Defaults to `nil`.
    public init(label: String, value: String, variant: InfoVariant? = nil, alignment: HorizontalAlignment? = nil) {
        self.label = label
        self.value = value
        self.variant = variant
        self.alignment = alignment
        self.icon = nil
    }

    /// Creates a new `Info` view with an icon and a value
    /// - Parameters:
    ///   - icon: The icon to display on the leading edge of this component. It will have a 20x20pt size.
    ///   - value: The value to display on the trailign edge of the component.
    ///   - variant: Optional. A variant to use to style this component. MaisonKitUI ships with defaults of `error` and `highlighted`.
    ///   - alignment: Optional. The alignment that defines the position of the whitespace of the component. Defaults to `nil`.
    public init(icon: ImageSource, value: String, variant: InfoVariant? = nil, alignment: HorizontalAlignment? = nil) {
        self.icon = icon
        self.value = value
        self.variant = variant
        self.alignment = alignment
        self.label = nil
    }

    /// Creates a new `Info` view with just a value
    /// - Parameters:
    ///   - infoValue: The value to display on the component.
    ///   - variant: Optional. A variant to use to style this component. MaisonKitUI ships with defaults of `error` and `highlighted`.
    ///   - alignment: Optional. The alignment that defines the position of the whitespace of the component. Defaults to `nil`.
    public init(infoValue: String, variant: InfoVariant? = nil, alignment: HorizontalAlignment? = nil) {
        self.value = infoValue
        self.variant = variant
        self.alignment = alignment
        self.label = nil
        self.icon = nil
    }

    public var body: some View {
        self.style.makeBody(configuration: InfoStyleConfiguration(label: self.label.map { InfoStyleConfiguration.Label(text: $0) },
                                                                  value: self.value.map { InfoStyleConfiguration.Value(text: $0) },
                                                                  icon: self.icon.map { InfoStyleConfiguration.Icon(source: $0) },
                                                                  variant: self.variant,
                                                                  alignment: self.alignment,
                                                                  mode: self.label != nil ? .label : self.icon != nil ? .icon : .none )
        ).eraseToAnyView()
    }
}

#if DEBUG
struct Info_Previews: PreviewProvider {
    static var previews: some View {
        ScrollView {
            VStack {
                Divider(title: "Trailing spacer").padding(.top)
                Info(icon: .system(name: "star"), value: "Value", alignment: .trailing)
                Info(icon: .system(name: "star"), value: "Value", variant: .error, alignment: .trailing)
                Info(icon: .system(name: "star"), value: "Value", variant: .highlighted, alignment: .trailing)
                Info(label: "Label", value: "Value", alignment: .trailing)
                Info(label: "Label", value: "Value", variant: .error, alignment: .trailing)
                Info(label: "Label", value: "Value", variant: .highlighted, alignment: .trailing)
                Info(infoValue: "Value", alignment: .trailing)
                Info(infoValue: "Value", variant: .error, alignment: .trailing)
                Info(infoValue: "Value", variant: .highlighted, alignment: .trailing)
            }
            VStack {
                Divider(title: "No spacer").padding(.top)
                Info(icon: .system(name: "star"), value: "Value")
                Info(icon: .system(name: "star"), value: "Value", variant: .error)
                Info(icon: .system(name: "star"), value: "Value", variant: .highlighted)
                Info(label: "Label", value: "Value")
                Info(label: "Label", value: "Value", variant: .error)
                Info(label: "Label", value: "Value", variant: .highlighted)
                Info(infoValue: "Value")
                Info(infoValue: "Value", variant: .error)
                Info(infoValue: "Value", variant: .highlighted)
            }
            VStack {
                Divider(title: "Center spacer").padding(.top)
                Info(icon: .system(name: "star"), value: "Value", alignment: .center)
                Info(icon: .system(name: "star"), value: "Value", variant: .error, alignment: .center)
                Info(icon: .system(name: "star"), value: "Value", variant: .highlighted, alignment: .center)
                Info(label: "Label", value: "Value", alignment: .center)
                Info(label: "Label", value: "Value", variant: .error, alignment: .center)
                Info(label: "Label", value: "Value", variant: .highlighted, alignment: .center)
                Info(infoValue: "Value", alignment: .center)
                Info(infoValue: "Value", variant: .error, alignment: .center)
                Info(infoValue: "Value", variant: .highlighted, alignment: .center)
            }
            VStack {
                Divider(title: "Leading spacer").padding(.top)
                Info(icon: .system(name: "star"), value: "Value", alignment: .leading)
                Info(icon: .system(name: "star"), value: "Value", variant: .error, alignment: .leading)
                Info(icon: .system(name: "star"), value: "Value", variant: .highlighted, alignment: .leading)
                Info(label: "Label", value: "Value", alignment: .leading)
                Info(label: "Label", value: "Value", variant: .error, alignment: .leading)
                Info(label: "Label", value: "Value", variant: .highlighted, alignment: .leading)
                Info(infoValue: "Value", alignment: .leading)
                Info(infoValue: "Value", variant: .error, alignment: .leading)
                Info(infoValue: "Value", variant: .highlighted, alignment: .leading)
            }
            VStack {
                Divider(title: "Stack Style").padding(.top)
                Info(label: "Label", value: "Value").infoStyle(.stacked)
                Info(label: "Label", value: "Value", variant: .warning).infoStyle(.stacked)
                Info(infoValue: "Value").infoStyle(.stacked)
                Info(icon: .system(name: "star"), value: "Value").infoStyle(.stacked)
            }
        }
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
