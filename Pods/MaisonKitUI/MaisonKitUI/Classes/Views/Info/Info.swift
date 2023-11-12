// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// An information view that can display text, an image or whitespace next to a text value.
public struct Info: View {

    fileprivate enum Constants {
        static let iconSize = CGSize(width: 16, height: 16)
    }

    fileprivate enum Mode {
        case label(String)
        case icon(ImageSource)
    }

    private let value: String
    private let mode: Mode?
    private let variant: InfoVariant?
    private let alignment: HorizontalAlignment?

    /// Creates a new `Info` view with a label and value.
    /// - Parameters:
    ///   - label: The title to display on the leading edge of the component.
    ///   - value: The value to display on the trailign edge of the component.
    ///   - variant: Optional. A variant to use to style this component. MaisonKitUI ships with defaults of `error` and `highlighted`.
    ///   - alignment: Optional. The alignment that defines the position of the whitespace of the component. Defaults to `nil`.
    public init(label: String, value: String, variant: InfoVariant? = nil, alignment: HorizontalAlignment? = nil) {
        self.mode = .label(label)
        self.value = value
        self.variant = variant
        self.alignment = alignment
    }

    /// Creates a new `Info` view with an icon and a value
    /// - Parameters:
    ///   - icon: The icon to display on the leading edge of this component. It will have a 20x20pt size.
    ///   - value: The value to display on the trailign edge of the component.
    ///   - variant: Optional. A variant to use to style this component. MaisonKitUI ships with defaults of `error` and `highlighted`.
    ///   - alignment: Optional. The alignment that defines the position of the whitespace of the component. Defaults to `nil`.
    public init(icon: ImageSource, value: String, variant: InfoVariant? = nil, alignment: HorizontalAlignment? = nil) {
        self.mode = .icon(icon)
        self.value = value
        self.variant = variant
        self.alignment = alignment
    }

    /// Creates a new `Info` view with just a value
    /// - Parameters:
    ///   - infoValue: The value to display on the component.
    ///   - variant: Optional. A variant to use to style this component. MaisonKitUI ships with defaults of `error` and `highlighted`.
    ///   - alignment: Optional. The alignment that defines the position of the whitespace of the component. Defaults to `nil`.
    public init(infoValue: String, variant: InfoVariant? = nil, alignment: HorizontalAlignment? = nil) {
        self.mode = nil
        self.value = infoValue
        self.variant = variant
        self.alignment = alignment
    }

    @ViewBuilder
    private var title: some View {
        Text.title(self.value)
    }

    public var body: some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(for: self.mode.stylistIdentifier,
                                                            variant: self.variant)) {
            HStack(alignment: self.mode.verticalAlignment, spacing: 3) {
                switch self.mode {
                case .icon(let imageSource):
                    self.content(view: self.icon(from: imageSource))
                case .label(let label):
                    self.content(view: self.label(label))
                case .none:
                    self.content(view: nil)
                }
            }
            .padding(1)
            .style("background")
        }
    }

    @ViewBuilder
    private func content(view: (any View)?) -> some View {
        if let alignment {
            switch alignment {
            case .leading:
                Spacer()
                view?.eraseToAnyView()
                self.title
            case .center:
                view?.eraseToAnyView()
                Spacer()
                self.title
            case .trailing:
                view?.eraseToAnyView()
                self.title
                Spacer()
            default:
                view?.eraseToAnyView()
                self.title
            }
        } else {
            view?.eraseToAnyView()
            self.title
        }
    }

    @ViewBuilder
    private func icon(from imageSource: ImageSource) -> some View {
        MaisonKitImage(source: imageSource)
            .frame(width: Constants.iconSize.width,
                   height: Constants.iconSize.height)
    }

    @ViewBuilder
    private func label(_ label: String) -> some View {
        Text.subtitle(label)
    }
}

private extension Optional where Wrapped == Info.Mode {
    var stylistIdentifier: StylistIdentifier {
        switch self {
        case .icon, .none:
            return "info"
        case .label:
            return "info-label"
        }
    }

    var verticalAlignment: VerticalAlignment {
        switch self {
        case .label, .none:
            return .firstTextBaseline
        case .icon:
            return .top
        }
    }
}

#if DEBUG
struct Info_Previews: PreviewProvider {
    static var previews: some View {
        ScrollView {
            VStack {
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
        }
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
