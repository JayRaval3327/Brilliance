// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

struct ProductRow: View {

    private let image: ImageSource
    private let name: String
    private let category: String
    private let info: [InfoData]
    private let tagStatus: (any View)?
    private let actionView: (any View)?
    private let price: String?
    private let salePrice: String?

    /// Creates new `ProductRow`
    /// - Parameters:
    ///   - image: Product image.
    ///   - name: Product name.
    ///   - category: Product category.
    ///   - info: Product informations.
    ///   - price: Product price.
    ///   - salePrice: Product sales parice.
    ///   - tagStatus: Product status.
    ///   - actionView: A view recommended to be `Button` to be used in the item to execute an extra action.
    init(image: ImageSource,
         name: String,
         category: String,
         info: [InfoData],
         price: String?,
         salePrice: String?,
         tagStatus: (any View)?,
         actionView: (any View)?) {
        self.image = image
        self.name = name
        self.category = category
        self.info = info
        self.price = price
        self.salePrice = salePrice
        self.tagStatus = tagStatus
        self.actionView = actionView
    }

    var body: some View {
        StylableGroup("product-row") {
            HStack(alignment: .top, spacing: 10) {
                ZStack(alignment: .topLeading) {
                    MaisonKitImage(source: self.image)
                        .aspectRatio(1, contentMode: .fit)
                        .frame(width: 110)
                        .unredacted()
                        .style("image/background")
                    if let tagStatus {
                        tagStatus
                            .eraseToAnyView()
                            .padding(8)
                    }
                }
                VStack(alignment: .leading, spacing: 6) {
                    Group {
                        Text.title(self.name)
                        Text.subtitle(self.category)
                        ForEach(self.info) { data in
                            switch data.style {
                            case .label(let label):
                                Info(label: label,
                                     value: data.value,
                                     variant: data.variant,
                                     alignment: .trailing)
                            case .icon(let icon):
                                Info(icon: icon,
                                     value: data.value,
                                     variant: data.variant,
                                     alignment: .trailing)
                            case .none:
                                Info(infoValue: data.value, variant: data.variant)
                            }
                        }
                        if let actionView {
                            actionView
                                .eraseToAnyView()
                        }
                        PriceView(price: self.price, salePrice: self.salePrice)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
            }
            .style("background")
        }
    }
}

#if DEBUG
struct ProductRow_Previews: PreviewProvider {
    static var previews: some View {
        VStack {
            ProductRow(image: .url(URL(string: "https://picsum.photos/200")!),
                       name: "title",
                       category: "Category",
                       info: [.init(label: "label", value: "Value"),
                              .init(label: "label", value: "Value"),
                              .init(label: "label", value: "Value"),
                              .init(label: "label", value: "Value"),
                              .init(label: "label", value: "Value")],
                       price: "label",
                       salePrice: "180",
                       tagStatus: Tag(title: "label", padded: true).tagStyle(.status(indicatorColor: Color.green)),
                       actionView: Button(title: "edit",
                                          icon: .styledImage(identifier: "icon-edit"),
                                          isLoading: false,
                                          expandHorizontally: false,
                                          action: {})
                        .buttonStyle(.tertiary))
        }
        .padding()
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
