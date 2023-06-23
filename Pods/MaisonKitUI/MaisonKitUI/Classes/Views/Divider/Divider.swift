// Copyright © 2022 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// A view to separate distinct elements in a user interface.
/// Typically this is used to separate items in a list
public struct Divider: View {

    private var variant: String?
    private var title: String?
    private var orientation: DividerOrientation

    /// Defines in which direction the divider must extend.
    public enum DividerOrientation {
        /// Extend the `Divider` horizontally.
        case horizontal
        /// Extend the `Divider` vertically.
        case vertical
    }

    /// Creates a new `Divider` with a given `variant` to create a `StylableGroup`.
    /// - Parameter variant: the stylist identifier variant to use for the divider
    /// - Parameter orientation: Defines in which direction the divider must extend, default is horizontal
    public init(variant: String? = nil, orientation: DividerOrientation = .horizontal) {
        self.variant = variant
        self.title = nil
        self.orientation = orientation
    }

    /// Creates a new `Divider` with a title. The title will be in the center of the divider, as a `Text` element styled with `title`.
    /// Using this initialiser sets the `variant` to `title`.
    /// - Parameter title: a string to show in the center of the divider.
    /// - Parameter orientation: Defines in which direction the divider must extend, default is horizontal
    public init(title: String, orientation: DividerOrientation = .horizontal) {
        self.variant = "title"
        self.title = title
        self.orientation = orientation
    }

    public var body: some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(for: "divider", variant: self.variant)) {
            if let title = self.title {
                ZStack(alignment: .center) {
                    self.divider
                    Text(title)
                        .style("title")
                        .accessibilityValue(title)
                        .padding(.horizontal, self.orientation == .horizontal ? 5 : 4)
                        .padding(.vertical, self.orientation == .horizontal ? 4 : 5)
                        .style("overlay")
                }
            } else {
                // We used to use a `Divider` here, but it is difficult to style
                // with the stylist (the background property didn't seem to work very well with clear backgrounds)
                // So instead we use a `Rectangle` of height 1 and set the foreground and accent colors to `.clear`.
                self.divider
            }
        }.accessibilityLabel("divider")
    }

    @ViewBuilder
    private var divider: some View {
        Group {
            switch self.orientation {
            case .horizontal:
                Rectangle().frame(maxWidth: .infinity,
                                  minHeight: 1,
                                  idealHeight: 1,
                                  maxHeight: 1)
            case .vertical:
                Rectangle().frame(minWidth: 1,
                                  idealWidth: 1,
                                  maxWidth: 1,
                                  maxHeight: .infinity)
            }
        }
        .accentColor(.clear)
        .foregroundColor(.clear)
        .style("background")
    }
}

#if DEBUG
struct Divider_Previews: PreviewProvider {
    static var previews: some View {
        Group {
            Divider(title: "Label", orientation: .horizontal)
            Divider(title: "Label", orientation: .vertical)
            Divider()
            Divider(orientation: .vertical)
        }
        .frame(width: 300, height: 300)
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
