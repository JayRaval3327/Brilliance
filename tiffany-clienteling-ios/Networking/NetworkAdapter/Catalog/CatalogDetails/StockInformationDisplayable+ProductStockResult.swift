// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKit

extension StockInformationDisplayable {

    private enum Constants {
        static let lastUpdatedDateFormatter: DateFormatter = {
            let formatter = DateFormatter()
            formatter.calendar = Calendar.autoupdatingCurrent
            formatter.locale = Locale.autoupdatingCurrent
            formatter.setLocalizedDateFormatFromTemplate("MMM dd, HH:mm")
            return formatter
        }()
    }

    private enum Labels {
        static let singularUnitsSubtitle = MKLocalizedString("stock-details.check-stock.row.subtitle",
                                                             comment: "The subtitle for the number of units in stock in a particular store in plural")
        static let available = MKLocalizedString("stock-details.my-store.description.available", comment: "Stock details item available description")
        static let unavailable = MKLocalizedString("stock-details.my-store.description.not-available", comment: "Stock details item not available description")
        static let myStoreTitle = MKLocalizedString("stock-details.my-store.title", comment: "Stock view my store title")
    }

    init(from result: ProductStockResult) {
        let currentStore = result.stocks.currentStore
        var data = Array(result.stocks.regions)
        data.insert(PrivacyAwareProductStockSummary.Data(area: Labels.myStoreTitle,
                                                         amount: currentStore.quantityLabel,
                                                         isInStock: currentStore.isAvailable), at: 0)

        var items = result.stocks.regions?.map { stockItem in
            return StockInformationObject(title: stockItem.quantityLabel,
                                          subtitle: stockItem.name,
                                          stockInformationItems: stockItem.shops.map { shop in
                let subtitle = String(format: Labels.singularUnitsSubtitle, shop.quantity)
                return StockInformationItem(amountTitle: "\(shop.quantity)",
                                            amountSubtitle: subtitle,
                                            inStock: shop.quantity > 0,
                                            title: shop.name,
                                            subtitle: shop.address)
            },
                                          lastUpdated: stockItem.lastUpdated.map { Constants.lastUpdatedDateFormatter.string(from: $0.value) })
        } ?? []
        let currentStoreStockAvailablityLabel = currentStore.isAvailable ? Labels.available : Labels.unavailable
        items.insert(StockInformationObject(
            title: currentStore.quantityLabel,
            subtitle: Labels.myStoreTitle,
            stockInformationItems: [
                StockInformationItem(
                    amountTitle: currentStore.quantityLabel,
                    amountSubtitle: String(format: Labels.singularUnitsSubtitle, currentStore.quantity),
                    inStock: currentStore.isAvailable,
                    title: currentStoreStockAvailablityLabel)
            ],
            lastUpdated: currentStore.lastUpdated.map { Constants.lastUpdatedDateFormatter.string(from: $0.value) }),
                     at: 0)

        self.init(items: items, stockSummary: PrivacyAwareProductStockSummary(stockInfo: data))
    }
}

private extension Array where Element == PrivacyAwareProductStockSummary.Data {
    init(_ regions: [ProductStockDetailsRegions]?) {
        guard let regions else { self = []; return }
        self = regions.map { return PrivacyAwareProductStockSummary.Data(area: $0.name,
                                                                         amount: $0.quantityLabel,
                                                                         isInStock: $0.isAvailable)
        }
    }
}
