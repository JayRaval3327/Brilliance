// Copyright © 2020 LVMH. All rights reserved.

import MaisonKit
import Combine

extension NetworkAdapter: CatalogDetailsAdapter {

    func getProductStock(productId: String) -> AnyPublisher<Result<StockInformationDisplayable, ErrorDisplayable>, Error> {
        return self.networking.getProductsV1StocksProductId(productId: productId,
                                                            shopId: Self.currentStoreCode,
                                                            acceptLanguage: self.currentAcceptLanguageHeaderValue)
        .unwrapDefaultSuccessResponse()
        .mapToResultViewModel { stock in
            return StockInformationDisplayable(from: stock)
        }
    }

    func getProductDetails(productId: String, selectedAttributes: [ProductAttributeID: String]?) -> AnyPublisher<Result<ProductDetailsDisplayable, ErrorDisplayable>, Error> {
        self.networking.getProductsV1ProductsProductIdsOrUpcs(productIdsOrUpcs: [productId],
                                                              shopId: Self.currentStoreCode,
                                                              currencyCode: Self.currentCurrencyCode,
                                                              ignoreNotFoundErrors: false,
                                                              attributes: selectedAttributes,
                                                              acceptLanguage: self.currentAcceptLanguageHeaderValue)
        .unwrapDefaultSuccessResponse()
        .mapToResultViewModel { result in
            guard let product = result.products.first else {
                throw ErrorDisplayable.emptyResult
            }
            return ProductDetailsDisplayable(from: product)
        }
        .catch { _ in
            let displayable = ErrorDisplayable(localizedDescription: String(format: MKLocalizedString("product-not-found.description",
                                                                                                      comment: "The message for product not found"), productId),
                                               localizedTitle: MKLocalizedString("product-not-found.title",
                                                                                 comment: "The title for product not found"),
                                               image: ImageSource.styledImage(identifier: "icon-lrg-fail-results"))
            return Just(Result<ProductDetailsDisplayable, ErrorDisplayable>.failure(displayable)).setFailureType(to: Error.self)
        }.eraseToAnyPublisher()
    }
}
