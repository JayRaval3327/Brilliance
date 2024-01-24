// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI

/// A `BlockStyle` implementation that is usually used for displaying product availability.
/// You can either use an icon or text
public struct AvailabilityBlockStyle: BlockStyle {

    /// The availability options for this block style which will be either available or out of stock.
    public enum Availability: String {
        /// The available variant
        case available = "available"
        /// The out of stock variant
        case outOfStock = "out-of-stock"
    }

    private let availability: Availability
    private let shouldShowIcon: Bool

    /// Creates a new `AvailabilityBlockStyle` with the given availability and a boolean
    /// indicating whether we should show an icon or a label.
    /// - Parameters:
    ///   - availability: the availability that the style should represent
    ///   - shouldShowIcon: a boolean indicating whether or not the body of this style should show an icon or a label.
    ///   Defaults to `false` which means to show the label.
    public init(availability: Availability, shouldShowIcon: Bool = false) {
        self.availability = availability
        self.shouldShowIcon = shouldShowIcon
    }

    @ViewBuilder
    public func makeBody(configuration: Configuration) -> some View {
        StylableGroup(StylistIdentifier(self.availability.rawValue).within("availability").description) {
            VStack(alignment: .center, spacing: 8) {
                if self.shouldShowIcon {
                    configuration.icon
                        .frame(width: 20, height: 20)
                } else {
                    configuration.title
                }
                configuration.subtitle
            }
            .padding(10)
            .style("background")
        }
    }
}

public extension BlockStyle where Self == AvailabilityBlockStyle {

    /// Convenience var to create a new `BlockStyle` of type `AvailabilityBlockStyle` with an `.available` style and a label
    static var available: some BlockStyle { return AvailabilityBlockStyle(availability: .available) }
    /// Convenience var to create a new `BlockStyle` of type `AvailabilityBlockStyle` with an `.outOfStock` style and a label
    static var outOfStock: some BlockStyle { return AvailabilityBlockStyle(availability: .outOfStock) }
    /// Convenience var to create a new `BlockStyle` of type `AvailabilityBlockStyle` with an `.available` style and an icon
    static var availableIcon: some BlockStyle { return AvailabilityBlockStyle(availability: .available, shouldShowIcon: true) }
    /// Convenience var to create a new `BlockStyle` of type `AvailabilityBlockStyle` with an `.outOfStock` style and an icon
    static var outOfStockIcon: some BlockStyle { return AvailabilityBlockStyle(availability: .outOfStock, shouldShowIcon: true) }
}
