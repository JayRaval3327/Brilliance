// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// A form type for presenting pricing in a form.
public struct FormTypeTotals: View {

    /// The info item to present in this component
    public struct Item {
        /// The label of the item, for example "Subtotal".
        public let label: String
        /// The value of the item, this will usually be a price.
        public let value: String
        /// The item info variant, for example `.highlighted`.
        public let variant: InfoVariant?

        /// Creates a new `FormTypeTotals.Item` instance.
        /// - Parameters:
        ///   - label: The label of the item, for example "Subtotal".
        ///   - value: The value of the item, this will usually be a price.
        ///   - variant: The item info variant, for example `.highlighted`.
        public init(label: String, value: String, variant: InfoVariant? = nil) {
            self.label = label
            self.value = value
            self.variant = variant
        }
    }

    private let items: [Item]
    private let whitespacePosition: HorizontalAlignment

    /// Creates a `PricingBreakdownView`.
    /// - Parameters:
    ///   - items: The component info items..
    ///   - whitespacePosition: Used to determine how to align the view.
    ///   The alignment property specifies where the whitespace will be positioned relative to the title and value.
    public init(items: [Item], whitespacePosition: HorizontalAlignment = .leading) {
        self.items = items
        self.whitespacePosition = whitespacePosition
    }

    public var body: some View {
        StylableGroup("form-type-totals") {
            self.buildContent()
        }
    }

    @ViewBuilder
    private func buildContent() -> some View {
        Grid(horizontalSpacing: 0, verticalSpacing: 8) {
            ForEach(0..<self.items.count, id: \.self) { index in
                GridRow {
                    Info(label: self.items[index].label,
                         value: self.items[index].value,
                         variant: self.items[index].variant,
                         alignment: self.whitespacePosition)
                }.fixedSize(horizontal: false, vertical: true)
            }
        }
        .infoStyle(TotalsInfoStyle())
    }
}

#if DEBUG
struct FormTypeTotals_Previews: PreviewProvider {
    static let items: [FormTypeTotals.Item] = [
        .init(label: "Subtotal:", value: "$395,00"),
        .init(label: "Tasks:", value: "$177,30"),
        .init(label: "Total:", value: "$1,162,30", variant: .highlighted)
    ]

    static var previews: some View {
        VStack(spacing: 20) {
            FormTypeTotals(items: items, whitespacePosition: .leading)
            FormTypeTotals(items: items, whitespacePosition: .center)
            FormTypeTotals(items: items, whitespacePosition: .trailing)
        }
        .padding()
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif

private struct TotalsInfoStyle: InfoStyle {
    func makeBody(configuration: Configuration) -> some View {
        let identifier = StylistIdentifier.buildFullIdentifier(
            for: configuration.stylistIdentifier,
            variant: configuration.variant)
        StylableGroup(identifier) {
            Group {
                switch configuration.alignment {
                case .trailing?:
                    self.buildLabel(configuration.label)
                    self.buildValue(configuration.value)
                    Spacer()
                case .center?:
                    self.buildLabel(configuration.label)
                    Spacer()
                    self.buildValue(configuration.value)
                default:
                    Spacer()
                    self.buildLabel(configuration.label)
                    self.buildValue(configuration.value)
                }
            }
            .padding(1)
            .style("background")
        }
    }

    @ViewBuilder
    private func buildLabel<Label: View>(_ label: Label) -> some View {
        label.gridColumnAlignment(.leading)
    }

    @ViewBuilder
    private func buildValue<Value: View>(_ value: Value) -> some View {
        value.gridColumnAlignment(.trailing)
    }
}
