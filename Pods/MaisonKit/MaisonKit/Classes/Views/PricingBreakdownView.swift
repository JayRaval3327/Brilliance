// Copyright © 2021 LVMH. All rights reserved.

import SwiftUI
import MaisonKitUI

/// A view that displays pricing information for a transaction
public struct PricingBreakdownView: View {

    private enum Labels {
        static let priceTitle = MKLocalizedString("pricing-item.title",
                                                  comment: "The pricing item title. The place holder is the item title.")
    }

    /// Determines how to align text of the pricing items and the info.
    public enum AlignmentOption {
        /// Alignment: title, price, spacer.
        case leading
        /// Alignment: spacer, title, price.
        case trailing
        /// Alignment: title, spacer, price.
        case center
    }

    private let items: [PricingItem]
    private let alignmentOption: AlignmentOption

    /// Creates a `PricingBreakdownView`.
    /// - Parameters:
    ///   - items: The pricing items of the transaction, such as amount, tax and total.
    ///   - alignmentOption: Used to determine how to align the view.
    public init(items: [PricingItem], alignmentOption: AlignmentOption = .trailing) {
        self.items = items
        self.alignmentOption = alignmentOption
    }

    public var body: some View {
        FormTypeTotals(items: self.items.map { FormTypeTotals.Item(label: String(format: Labels.priceTitle, $0.title),
                                                                   value: $0.subtitle,
                                                                   variant: $0.isHighlighted ? .highlighted : nil) },
                       whitespacePosition: HorizontalAlignment(from: self.alignmentOption))
    }
}

private extension HorizontalAlignment {
    // The alignments are opposite because the FormTypeTotals form takes a the alignemnt for the whitespace
    init(from alignment: PricingBreakdownView.AlignmentOption) {
        switch alignment {
        case .leading:
            self = .trailing
        case .trailing:
            self = .leading
        case .center:
            self = .center
        }
    }
}
