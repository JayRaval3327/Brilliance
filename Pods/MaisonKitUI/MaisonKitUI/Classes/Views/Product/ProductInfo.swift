// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// The product information view, shows the product name, category, ID/SKU and price.
/// It also has the ability to show an icon on the top trailing edge that can be tapped.
public struct ProductInfo: View {

    /// The icon to display on the top-trailing edge
    public struct Icon {

        /// The source of the image for the icon. Usually you will use a `.styledImage`
        public let icon: ImageSource
        /// The action to perform when the icon is tapped
        public let action: () -> Void

        /// Create a new `Icon` for displaying on the `ProductInfo` component
        /// - Parameters:
        ///   - icon: The source of the image for the icon. Usually you will use a `.styledImage`
        ///   - action: The action to perform when the icon is tapped
        public init(icon: ImageSource, action: @escaping () -> Void) {
            self.icon = icon
            self.action = action
        }
    }

    /// The button on the `ProductInfo` to allow copying the value next to the category
    public struct CopyButton {

        /// The title of the button
        public let title: String
        /// The value to copy. Usually this will be the same as the title
        public let valueToCopy: String
        /// A closure to execute once the value has been copied. Usually you will show a toast message here to
        /// tell the user the value was copied.
        public let onCopied: () -> Void

        /// Creates a new `CopyButton` for use in the `ProductInfo` component
        /// - Parameters:
        ///   - title: The title of the button
        ///   - valueToCopy: The value to copy. Usually this will be the same as the title
        ///   - onCopied: A closure to execute once the value has been copied. Usually you will show a toast message here to
        ///   tell the user the value was copied.
        public init(title: String, valueToCopy: String, onCopied: @escaping () -> Void) {
            self.title = title
            self.valueToCopy = valueToCopy
            self.onCopied = onCopied
        }
    }

    private let productName: String
    private let category: String?
    private let copyButton: CopyButton?
    private let price: String?
    private let salePrice: String?
    private let icon: Icon?

    /// Creates a new view for `ProductInfo`. This view shows the product name,
    /// cateogry, and price.
    /// - Parameters:
    ///   - productName: The name of the product to show in the info component. This is styled in a prominent way.
    ///   - category: Optional. Shown below the product name in a muted tone.
    ///   - copyButton: Optional. Shown next to the category, separated by a `/` if the category is available.
    ///   - price: Optional. The price of the product, shown below the category. Depending on whether the `salePrice`
    ///   is provided, the style of the `price` view will change.
    ///   - salePrice: Optional. If available, it will condition the style of the price (if the price is avalable).
    ///   Will usually be shown in a highlighted state.
    ///   - icon: An icon to display on the top-trailing edge of the component.
    public init(productName: String,
                category: String? = nil,
                copyButton: CopyButton? = nil,
                price: String? = nil,
                salePrice: String? = nil,
                icon: Icon? = nil) {
        self.productName = productName
        self.category = category
        self.copyButton = copyButton
        self.price = price
        self.salePrice = salePrice
        self.icon = icon
    }

    private var copyButtonStyle: MaisonKitButtonStyle {
        return MaisonKitButtonStyle(identifier: "button-tertiary", padding: EdgeInsets())
    }

    @ViewBuilder
    private var subtitle: some View {
        Group {
            if let category, let copyButton {
                HStack(spacing: 4) {
                    Text(verbatim: category)
                    Text(verbatim: "/")
                    self.buildCopyButton(copyButton)
                }
            } else if let category {
                Text(verbatim: category)
            } else if let copyButton {
                self.buildCopyButton(copyButton)
            }
        }
        .style("subtitle")
        .padding(.top, 4)
    }

    public var body: some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(for: "product",
                                                            variant: "info")) {
            VStack(alignment: .leading, spacing: 0) {
                HStack(alignment: .firstTextBaseline, spacing: 2) {
                    Text(verbatim: self.productName)
                        .fixedSize(horizontal: false, vertical: true)
                        .style("title")
                    Spacer()
                    if let icon {
                        Button(icon: icon.icon, action: icon.action)
                            .buttonStyle(.plain)
                    }
                }
                .padding(.top, 8)
                self.subtitle
                PriceView(price: self.price, salePrice: self.salePrice)
                    .padding(.top, 6)
                Divider()
                    .padding(.top, 12)
            }
            .padding(.horizontal)
            .style("background")
        }
    }

    @ViewBuilder
    private func buildCopyButton(_ copyButton: CopyButton) -> some View {
        Button(title: copyButton.title,
               icon: .styledImage(identifier: "icon-copy"),
               action: {
            UIPasteboard.general.string = copyButton.valueToCopy
            copyButton.onCopied()
        }).buttonStyle(self.copyButtonStyle)
    }
}

#if DEBUG
struct ProductInfo_Previews: PreviewProvider {
    static var previews: some View {
        VStack {
            ProductInfo(productName: "Product name")
            ProductInfo(productName: "Product name",
                        category: "Category")
            ProductInfo(productName: "Product name",
                        category: "Category",
                        copyButton: ProductInfo.CopyButton(title: "SKU",
                                                           valueToCopy: "123456",
                                                           onCopied: { }),
                        price: "PRICE")
            ProductInfo(productName: "Product name",
                        copyButton: ProductInfo.CopyButton(title: "SKU",
                                                           valueToCopy: "123456",
                                                           onCopied: { }),
                        price: "PRICE")
            ProductInfo(productName: "Product name",
                        copyButton: ProductInfo.CopyButton(title: "SKU",
                                                           valueToCopy: "123456",
                                                           onCopied: { }),
                        salePrice: "PRICE")
            ProductInfo(productName: "Product name",
                        category: "Category",
                        copyButton: ProductInfo.CopyButton(title: "SKU",
                                                           valueToCopy: "123456",
                                                           onCopied: { }),
                        price: "PRICE",
                        salePrice: "PRICE",
                        icon: ProductInfo.Icon(icon: .system(name: "heart"), action: { }))
        }
        .frame(width: 300)
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
