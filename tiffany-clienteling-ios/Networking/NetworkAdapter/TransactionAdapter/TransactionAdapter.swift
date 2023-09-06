// Copyright © 2020 LVMH. All rights reserved.

import Foundation
import Combine
import MaisonKit
import Contacts

extension NetworkAdapter: TransactionAdapter {
    func getTransactionDetails(transactionId: String) -> AnyPublisher<Result<TransactionDetailsDisplayable, ErrorDisplayable>, Error> {
        let transactionId = transactionId.components(separatedBy: "@").first ?? transactionId
        return networking.transactionsControllerFindOneV2(transactionId: transactionId)
            .unwrapResponse()
            .mapToResultViewModel { transaction in
                return TransactionDetailsDisplayable(transaction)
            }
    }
}

extension Publisher where Output == TransactionsControllerFindOneV2Responses {
    func unwrapResponse() -> Publishers.TryMap<Self, TransactionV2> {
        self.tryMap { response in
            switch response {
            case .status200(let response):
                return response
            case .internalServerError(let json),
                    .notFoundError(let json),
                    .badRequestError(let json),
                    .unauthorizedError(let json):
                if let message = json.getErrorMessage() {
                    throw ErrorDisplayable(localizedDescription: message)
                }
                fallthrough
            default:
                throw DefaultAPIError()
            }
        }
    }
}

extension TransactionDetailsDisplayable {
    init(_ transaction: TransactionV2) {
        let items = transaction.products.map {
            TransactionDetailsDisplayable.Item(orderItem: $0)
        }

        let fields = transaction.additionalData.map { data -> OrderSectionField in
            let price = PriceType.price(.currency(CurrencyConvertable(fractionalUnitAmount: data.price.value,
                                                                      numberOfFractionalUnitsInMonetaryUnit: data.price.divisor,
                                                                      currencyCode: data.price.currency), nil)).toString()
            return OrderSectionField(title: data.name,
                                     subtitle: data.type,
                                     tag: price,
                                     onTap: nil)
        }

        let details: [AdditionalDetailsSection] = [
            .paymentInformation(fields: transaction.payments.compactMap { OrderSectionField(orderPayment: $0) }),
            .clientInformation(fields: [
                transaction.billingAddress.map {
                    let postalAddress = CNMutablePostalAddress(address: $0)
                    return OrderSectionField.billingAddress(address: postalAddress)
                },
                transaction.shippingAddress.map {
                    let postalAddress = CNMutablePostalAddress(address: $0)
                    return OrderSectionField.shippingAddress(address: postalAddress)
                }
            ].compactMap { $0 })
        ]

        self.init(header: TransactionDetailsDisplayable.Header(
            headline: TypedField(value: .datetime(transaction.datetime.value)),
            title: TypedField(value: .currency(CurrencyConvertable(fractionalUnitAmount: transaction.totalPrice.value,
                                                                   numberOfFractionalUnitsInMonetaryUnit: transaction.totalPrice.divisor,
                                                                   currencyCode: transaction.totalPrice.currency), nil)),
            quantity: transaction.products.count,
            status: MaisonKit.TransactionStatus(orderStatus: transaction.status),
            transactionReference: transaction.id,
            additionalInformation: [
                transaction.store.map { TypedField(value: .text(lines: [$0.name]), icon: "icon-location") },
                TypedField(value: .text(lines: [transaction.advisorName]), icon: "icon-associate")
            ].compactMap { $0 }),
                  items: items,
                  sectionFields: fields,
                  pricingData: Self.buildPricingItems(from: transaction),
                  additionalDetails: details
        )
    }

    private static func buildPricingItems(from transaction: TransactionV2) -> [PricingItem] {
        let currencyFromPrice: (Price) -> CurrencyConvertable = { price in
            return CurrencyConvertable(fractionalUnitAmount: price.value,
                                       numberOfFractionalUnitsInMonetaryUnit: price.divisor,
                                       currencyCode: price.currency)
        }

        return .items(subtotal: currencyFromPrice(transaction.subtotal),
                      taxes: currencyFromPrice(transaction.tax ?? Price(currency: transaction.totalPrice.currency, divisor: 0, value: 0)),
                      total: currencyFromPrice(transaction.totalPrice))
    }
}

private extension OrderSectionField {
    init?(orderPayment: TransactionPayment) {

        let amount = CurrencyConvertable(fractionalUnitAmount: orderPayment.amount.value,
                                         numberOfFractionalUnitsInMonetaryUnit: orderPayment.amount.divisor,
                                         currencyCode: orderPayment.amount.currency)

        let paymentInformation = orderPayment.paymentLink.map { TransactionPaymentInformation(status: orderPayment.status.rawValue,
                                                                                              paymentId: orderPayment.id,
                                                                                              paymentLink: $0) }
        if let paymentInformation = paymentInformation {
            self.init(title: MKLocalizedString("payment-information.pay-by-link.title", comment: "The title for pay by link"),
                      subtitle: orderPayment.datetime.map { DateFormatter.default.string(from: $0.value) },
                      tag: amount.toString(),
                      paymentInformation: paymentInformation)
        } else {
            self.init(title: orderPayment.paymentProvider,
                      subtitle: orderPayment.datetime.map { DateFormatter.default.string(from: $0.value) },
                      tag: amount.toString())
        }
    }
}

extension MaisonKit.TransactionStatus {
    init(orderStatus: tiffany_clienteling_ios.TransactionStatus) {
        switch orderStatus {
        case .activated, .draft:
            self = .pending
        case .cancelled:
            self = .expired
        case .paid, .deliveryInProgress, .deliveredToStore, .deliveredToClient:
            self = .paid
        case .unknown:
            self = .unknown
        }
    }
}

private extension TransactionDetailsDisplayable.Item {
    init(orderItem: TransactionItemV2) {
        self.init(id: orderItem.sku,
                  headline: orderItem.category.name,
                  title: orderItem.name,
                  tag: CurrencyConvertable(fractionalUnitAmount: orderItem.price.includingTax.value,
                                           numberOfFractionalUnitsInMonetaryUnit: orderItem.price.includingTax.divisor,
                                           currencyCode: orderItem.price.includingTax.currency).toString(),
                  specifications: orderItem.attributes.map { attr in
            LabeledValue(label: attr.displayName, value: attr.displayValue)
        },
                  sku: orderItem.sku,
                  imageURL: orderItem.image)
    }
}

private extension CNMutablePostalAddress {
    convenience init(address: Address) {
        self.init()
        if let street = address.street {
            self.street = street
        }
        if let postCode = address.postalCode {
            self.postalCode = postCode
        }
        if let city = address.city {
            self.city = city
        }
        if let state = address.state {
            self.state = state
        }
        if let country = address.country {
            self.country = country
        }
    }
}
extension TransactionDetailsDisplayable {
    static let dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.locale = Locale.autoupdatingCurrent
        return formatter
    }()
}

extension TransactionDetailsDisplayable {
    init(_ transaction: Transaction) {
        let date = transaction.datetime
        let dateTypedField = TypedField(value: .datetime(date.value, .default))

//        let priceTypedField = transaction.price.map { TypedField(value: MaisonKit.TypedValue(from: $0)) }
        
        let header = TransactionDetailsDisplayable.Header(
            headline: dateTypedField,
            title: nil,
            quantity: transaction.itemCount,
            status: .none,
            additionalInformation: [
                TypedField(value: .text(lines: [transaction.storeName]), icon: "icon-location"),
                transaction.advisorName.map { TypedField(value: .text(lines: [$0]), icon: "icon-associate") }
             ].compactMap { $0 })

        let itemModels = transaction.items?.map {
            TransactionDetailsDisplayable.Item($0)
        } ?? []

        self.init(
            header: header,
            items: itemModels
        )
    }
}

extension TransactionDetailsDisplayable.Item {
    init(_ item: TransactionItem) {
//        let totalPrice = MaisonKit.TypedValue(from: item.price).toString()
//        let specifications: [LabeledValue] = item.specifications.toLabeledValues().reversed()
        self.init(id: item.id,
                  headline: item.headline,
                  title: item.name,
                  tag: nil,
                  specifications: [],
                  sku: item.sku.isEmpty ? nil : item.sku,
                  imageURL: item.imageURL)
    }
}

extension Collection where Element == ITypedValue {
    func toLabeledValues() -> [LabeledValue] {
        map { item in
            LabeledValue(label: MKLocalizedString(item.translationKey ?? "", comment: ""),
                         value: MaisonKit.TypedValue(from: item).toString())
        }
    }
}
