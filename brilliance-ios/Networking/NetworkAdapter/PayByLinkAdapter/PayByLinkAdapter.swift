// Copyright © 2021 LVMH. All rights reserved.

import Foundation
import Combine
import MaisonKit
import Moya

extension NetworkAdapter: PayByLinkAdapter {
    private enum Labels {
        static let orderIdFieldTitle = MKLocalizedString("pbl.copy-order.order-id.title",
                                                         comment: "The title of the order ID cell")
        static let paymentAmountFieldTitle = MKLocalizedString("pbl.copy-order.payment-amount.title",
                                                               comment: "The title of the order ID cell")
        static let expiryDateFieldTitle = MKLocalizedString("pbl.copy-order.expiry-date.title",
                                                            comment: "The title of the order ID cell")
        static let expiryDateSubtitleFormat = MKLocalizedString("pbl.copy-order.expiry-date.format",
                                                                comment: "The title of the order ID cell")
        static let paymentLinkFieldTitle = MKLocalizedString("pbl.copy-order.payment-link.title",
                                                             comment: "The title of the order ID cell")
    }

    func retrieveOrder(orderId: String) -> AnyPublisher<Result<ConfirmOrderDisplayable, ErrorDisplayable>, Error> {
        return self.networking.getOrdersV1OrdersOrderId(orderId: orderId)
            .unwrapDefaultSuccessResponse()
            .mapToResultViewModel { order in
                return ConfirmOrderDisplayable(response: order)
            }
    }

    func createOrder(products: [OrderCreationItem], clientId: String, deliveryMethodId: String) -> AnyPublisher<Result<String, ErrorDisplayable>, Error> {
        let body = OrderCreationBody(clientId: clientId,
                                     deliveryType: DeliveryType(rawValue: deliveryMethodId) ?? .standard,
                                     items: products.map { OrderCreationBody.OrderCreationBodyItems(quantity: $0.quantity, sku: $0.productId) })
        return self.networking.postOrdersV1Orders(orderCreationBody: body)
            .unwrapDefaultSuccessResponse()
            .mapToResultViewModel { order in
                return order.orderId
            }
    }

    func getPaymentLink(orderId: String) -> AnyPublisher<Result<PaymentLinkDisplayable, ErrorDisplayable>, Error> {
        return self.networking.postOrdersV1PaymentsLinks(paymentCreationBody: PaymentCreationBody(orderId: orderId))
            .unwrapDefaultSuccessResponse()
            .mapToResultViewModel { link in
                return PaymentLinkDisplayable(id: link.id, url: link.url)
            }
    }

    func getCopyPaymentLinkDetails(linkId: String, orderId: String) -> AnyPublisher<Result<[TypedField], ErrorDisplayable>, Error> {
        return self.networking.getOrdersV1PaymentsLinksLinkId(linkId: linkId)
            .unwrapDefaultSuccessResponse()
            .mapToResultViewModel { paymentLinkResponse in
                return [
                    TypedField(id: "order_id_field",
                               title: Labels.orderIdFieldTitle,
                               value: MaisonKit.TypedValue.text(lines: [orderId]),
                               isCopyable: false,
                               icon: nil),
                    TypedField(id: "payment_amount_field",
                               title: Labels.paymentAmountFieldTitle,
                               value: MaisonKit.TypedValue.currency(CurrencyConvertable(fractionalUnitAmount: paymentLinkResponse.amount,
                                                                                        numberOfFractionalUnitsInMonetaryUnit: paymentLinkResponse.currency.divisor,
                                                                                        currencyCode: paymentLinkResponse.currency.code), nil),
                               isCopyable: false,
                               icon: nil),
                    TypedField(id: "expiry_date_field",
                               title: Labels.expiryDateFieldTitle,
                               value: .text(lines: [String(format: Labels.expiryDateSubtitleFormat,
                                                           DateFormatter.medium.string(from: paymentLinkResponse.expiresAt.value))]),
                               isCopyable: false,
                               icon: nil),
                    TypedField(id: "payment_link_field",
                               title: Labels.paymentLinkFieldTitle,
                               value: MaisonKit.TypedValue.text(lines: [paymentLinkResponse.url.absoluteString]),
                               isCopyable: true,
                               icon: nil)
                ]
            }
    }

    func cancelOrder(orderId: String) {
        // TODO: Implement canceling an order if necessary
    }

    func getTemplates(orderId: String, clientId: String, linkId: String) -> AnyPublisher<Result<TemplatesDisplayable, ErrorDisplayable>, Error> {
        let templatesPublisher = self.networking.templatesControllerFindAll(category: .payByLink)
            .unwrapDefaultSuccessResponse()
        let clientPlaceholderFieldsPublisher = self.getClientPlaceholderFieldsPublisher(clientId: clientId)
        let orderPlaceholderFieldsPublisher = self.getOrderPlaceholderFieldsPublisher(orderId: orderId)
        let paymentLinkPlaceholderFieldsPublisher = self.getPaymentLinkPlaceholderFieldsPublisher(linkId: linkId)

        return Publishers.Zip4(templatesPublisher,
                               clientPlaceholderFieldsPublisher,
                               orderPlaceholderFieldsPublisher,
                               paymentLinkPlaceholderFieldsPublisher)
        .map { (templatesResponse,
                clientPlaceholderFields,
                orderPlaceholderFields,
                paymentLinkPlaceholderFields) -> Result<TemplatesDisplayable, ErrorDisplayable> in
            let placeholderFields = clientPlaceholderFields + orderPlaceholderFields + paymentLinkPlaceholderFields + self.getUserPlaceholderFields()
            return .success(TemplatesDisplayable(templatesResponse.data.result, placeholders: placeholderFields))
        }.eraseToAnyPublisher()
    }

    func getPayByLinkClientOutreachChannels(clientID: String, orderID: String) -> AnyPublisher<Result<OutreachSelectionDisplayable, ErrorDisplayable>, Error> {
        return self.getClientOutreachChannels(clientID: clientID, channelTypes: [.text], additionalEntries: [.copyPayByLinkAction(orderID: orderID)])
    }

    func createInteraction(interaction: OutreachInteractionCreation, orderId: String) -> VoidResultPublisher {
        return self.createInteraction(interaction: interaction, context: .payByLink(orderId: orderId))
    }

    func getPBLProductInformation(for productOrMasterID: String, attributes: [ProductAttributeID : String]?) -> AnyPublisher<Result<PBLProductInformationDisplayable, ErrorDisplayable>, Error> {
        return self.networking.getProductsV1ProductsProductIdsOrUpcs(productIdsOrUpcs: [productOrMasterID],
                                                                     shopId: Self.currentStoreCode,
                                                                     currencyCode: Self.currentCurrencyCode,
                                                                     ignoreNotFoundErrors: false,
                                                                     attributes: attributes,
                                                                     acceptLanguage: self.currentAcceptLanguageHeaderValue)
        .unwrapDefaultSuccessResponse()
        .mapToResultViewModel { detailsResult in
            guard let first = detailsResult.products.first else { throw ErrorDisplayable.emptyResult }
            switch first {
            case .masterDetails(let masterDetails):
                return PBLProductInformationDisplayable(masterId: masterDetails.id,
                                                        productId: nil,
                                                        productName: masterDetails.name,
                                                        price: masterDetails.priceRange.map { PriceType(masterDetailsPriceRange: $0).toString() },
                                                        attributes: ProductAttributes(from: masterDetails))
            case .productDetails(let productDetails):
                return PBLProductInformationDisplayable(masterId: productDetails.masterId ?? productDetails.id,
                                                        productId: productDetails.id,
                                                        productName: productDetails.name,
                                                        price: productDetails.price.map {
                    return PriceType.price(.currency(CurrencyConvertable(fractionalUnitAmount: $0.value,
                                                                         numberOfFractionalUnitsInMonetaryUnit: $0.divisor,
                                                                         currencyCode: $0.currency), nil)).toString()
                }, attributes: productDetails.attributeValues.map { .init(from: $0) })
            }
        }
    }

    func getPayByLinkProductData(for productIds: [String]) -> AnyPublisher<Result<PayByLinkData, ErrorDisplayable>, Error> {
        self.networking.getProductsV1ProductsProductIdsOrUpcs(productIdsOrUpcs: productIds,
                                                              shopId: Self.currentStoreCode,
                                                              currencyCode: Self.currentCurrencyCode,
                                                              ignoreNotFoundErrors: false,
                                                              attributes: nil,
                                                              acceptLanguage: self.currentAcceptLanguageHeaderValue)
        .unwrapDefaultSuccessResponse()
        .mapToResultViewModel { products in
            return PayByLinkData(from: products.products)
        }
    }
}

extension ProductDetailsContext {
    var attributes: ProductAttributes {
        switch self {
        case .product(let productDetails):
            return productDetails.attributes ?? ProductAttributes(attributes: [], selectedAttributes: nil)
        case .master(let masterDetails):
            return masterDetails.attributes
        }
    }
}

// MARK: - Get template placeholders functions
private extension NetworkAdapter {
    func getOrderPlaceholderFieldsPublisher(orderId: String) -> AnyPublisher<[TemplatePlaceholder], Error> {
        return self.networking.getOrdersV1OrdersOrderId(orderId: orderId)
            .unwrapDefaultSuccessResponse()
            .map { order in
                let price = CurrencyConvertable(fractionalUnitAmount: Int(order.total),
                                                numberOfFractionalUnitsInMonetaryUnit: order.currency.divisor,
                                                currencyCode: order.currency.code).toString()
                return [
                    TemplatePlaceholder.replace(placeholder: "{@Order.Products}", replaceWith: order.items.map { $0.name }.joined(separator: " ,")),
                    TemplatePlaceholder.replace(placeholder: "{@Order.Amount}", replaceWith: price)
                ]
            }.eraseToAnyPublisher()
    }

    func getPaymentLinkPlaceholderFieldsPublisher(linkId: String) -> AnyPublisher<[TemplatePlaceholder], Error> {
        return self.networking.getOrdersV1PaymentsLinksLinkId(linkId: linkId)
            .unwrapDefaultSuccessResponse()
            .tryMap { link in
                return [
                    TemplatePlaceholder.replace(placeholder: "{@Order.PaymentLink}",
                                                replaceWith: link.url.absoluteString)
                ]
            }.eraseToAnyPublisher()
    }
}

extension PayByLinkData.ProductDetails {
    init(from: OrderItem, currency: Currency) {
        let imageURL = URL(string: from.image)
        let imageSource: ImageSource = imageURL.map { .url($0) } ?? .styledImage(identifier: "logo")
        self.init(id: from.id,
                  productMasterId: nil,
                  name: from.name,
                  image: imageSource,
                  category: from.category.name,
                  attributes: ProductAttributes(attributes: [], selectedAttributes: nil),
                  quantity: from.quantity,
                  price: PriceType.price(.currency(CurrencyConvertable(fractionalUnitAmount: from.amount.excludingTax,
                                                                       numberOfFractionalUnitsInMonetaryUnit: currency.divisor,
                                                                       currencyCode: currency.code), nil)).toString())
    }
}

private extension ConfirmOrderDisplayable {
    private enum OrderLabels {
        static let deliveryFieldTitle = MKLocalizedString("orders.confirm-order.delivery-section.title",
                                                          comment: "The title of the delivery section")
        static let clientFieldTitle = MKLocalizedString("orders.confirm-order.client-section.title",
                                                        comment: "The title of the client section")
        static let subtotalFieldTitle = MKLocalizedString("orders.confirm-order.subtotal-section.title",
                                                          comment: "The title of the subtotal section")
        static let taxFieldTitle = MKLocalizedString("orders.confirm-order.tax-section.title",
                                                     comment: "The title of the tax section")
        static let totalFieldTitle = MKLocalizedString("orders.confirm-order.total-section.title",
                                                       comment: "The title of the total section")
    }

    init(response: Order) {
        self.init(
            clientId: response.client.id,
            productsData: response.items.map {
                PayByLinkData.ProductDetails(from: $0, currency: response.currency)
            },
            sectionFields: [
                OrderSectionField(title: response.delivery.type.rawValue,
                                  subtitle: OrderLabels.deliveryFieldTitle,
                                  tag: CurrencyConvertable(fractionalUnitAmount: response.delivery.amount,
                                                           numberOfFractionalUnitsInMonetaryUnit: response.currency.divisor,
                                                           currencyCode: response.currency.code).toString(),
                                  onTap: nil),
                OrderSectionField(title: response.client.name,
                                  subtitle: OrderLabels.clientFieldTitle,
                                  onTap: nil)
            ],
            pricingData: [
                PricingItem(title: OrderLabels.subtotalFieldTitle,
                            subtitle: CurrencyConvertable(fractionalUnitAmount: Int(response.subtotal),
                                                          numberOfFractionalUnitsInMonetaryUnit: response.currency.divisor,
                                                          currencyCode: response.currency.code).toString()),
                PricingItem(title: OrderLabels.taxFieldTitle,
                            subtitle: CurrencyConvertable(fractionalUnitAmount: Int(response.tax),
                                                          numberOfFractionalUnitsInMonetaryUnit: response.currency.divisor,
                                                          currencyCode: response.currency.code).toString()),
                PricingItem(title: OrderLabels.totalFieldTitle,
                            subtitle: CurrencyConvertable(fractionalUnitAmount: Int(response.total),
                                                          numberOfFractionalUnitsInMonetaryUnit: response.currency.divisor,
                                                          currencyCode: response.currency.code).toString(),
                            isHighlighted: true)
            ])
    }
}
