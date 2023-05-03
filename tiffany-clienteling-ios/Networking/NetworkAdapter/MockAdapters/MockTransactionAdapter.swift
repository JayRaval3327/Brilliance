// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import Combine
import MaisonKit
import StylableSwiftUI
import Contacts

struct MockTransactionAdapter: TransactionAdapter {
    func getTransactionDetails(transactionId: String) -> AnyPublisher<Result<TransactionDetailsDisplayable, ErrorDisplayable>, Error> {

        let items = self.getTransactionItems()

        let transaction = TransactionDetailsDisplayable(
            header: TransactionDetailsDisplayable.Header(headline: TypedField(value: .datetime(Date())),
                                                         title: TypedField(value: .currency(CurrencyConvertable(fractionalUnitAmount: 3000,
                                                                                                                numberOfFractionalUnitsInMonetaryUnit: 100,
                                                                                                                currencyCode: "EUR"), nil)),
                                                         quantity: 2,
                                                         status: .paid,
                                                         transactionReference: UUID().uuidString,
                                                         additionalInformation: [
                                                            TypedField(value: .text(lines: ["In a pineapple"]), icon: "icon-location"),
                                                            TypedField(value: .text(lines: ["Spongebob Squarepants"]), icon: "icon-associate")
                                                         ]),
            items: items,
            sectionFields: self.getSectionFields(),
            pricingData: .items(subtotal: "€985,00", taxes: "€236,40", total: "€791,40"),
            additionalDetails: self.getAdditionalDetails()
        )

        return Just(.success(transaction))
            .setFailureType(to: Error.self)
            .delay(for: 1, scheduler: DispatchQueue.main)
            .eraseToAnyPublisher()
    }

    private func getAdditionalDetails() -> [AdditionalDetailsSection] {
        let address = CNMutablePostalAddress()
        address.country = "United Kingdom"
        address.city = "Cheswardine"
        address.postalCode = "TF9 2NR"
        address.street = "3 Park Heath Cottages"
        address.subAdministrativeArea = "Park Heath"
        address.isoCountryCode = "GB"

        return [
            .paymentInformation(fields: [
                OrderSectionField(date: Date(),
                                  title: "Deposit 50%",
                                  tag: "€430,00"),
                OrderSectionField(date: nil,
                                  title: "Pay by link",
                                  tag: "€150,00",
                                  paymentInformation: TransactionPaymentInformation(status: "Pending",
                                                                                    paymentId: "123-sdasd-123",
                                                                                    paymentLink: URL(string: "https://www.example.com")!))
            ]),
            .clientInformation(fields: [
                OrderSectionField(subtitle: "Billing Address",
                                  address: address)
            ])
        ]
    }

    private func getSectionFields() -> [OrderSectionField] {
        return [
            OrderSectionField(title: "Extended Warranty (3 years)",
                              subtitle: "Options",
                              tag: "€100,00",
                              onTap: nil),
            OrderSectionField(title: "France, Standard Delivery",
                              subtitle: "Delivery",
                              tag: "€25,00",
                              onTap: nil)
        ]
    }

    private func getTransactionItems() -> [TransactionDetailsDisplayable.Item] {
        let url = URL(string: "https://www.runnerjoy.com/media/catalog/product/cache/1/image/9df78eab33525d08d6e5fb8d27136e95/t/h/the150-1.jpg")

        return [
            TransactionDetailsDisplayable.Item(id: UUID().uuidString,
                                               headline: "Category",
                                               title: "Product Name duct Name duct Name duct Name",
                                               tag: CurrencyConvertable(fractionalUnitAmount: 1200,
                                                                        numberOfFractionalUnitsInMonetaryUnit: 100,
                                                                        currencyCode: "EUR").toString(),
                                               specifications: [
                                                LabeledValue(label: "Longer Label", value: "Very long value and more"),
                                                LabeledValue(label: "Label", value: "Value")
                                               ],
                                               sku: String(UUID().uuidString.prefix(6)),
                                               imageURL: url),
            TransactionDetailsDisplayable.Item(id: UUID().uuidString,
                                               headline: nil,
                                               title: "Product Name duct Name duct Name duct Name",
                                               tag: CurrencyConvertable(fractionalUnitAmount: 1200,
                                                                        numberOfFractionalUnitsInMonetaryUnit: 100,
                                                                        currencyCode: "EUR").toString(),
                                               specifications: [
                                                LabeledValue(label: "Label", value: "Value"),
                                                LabeledValue(label: "Label", value: "Value")
                                               ],
                                               sku: String(UUID().uuidString.prefix(6)),
                                               imageURL: url),
            TransactionDetailsDisplayable.Item(id: UUID().uuidString,
                                               headline: "Category",
                                               title: "Product Name",
                                               tag: nil,
                                               specifications: [
                                                LabeledValue(label: "Label", value: "Value"),
                                                LabeledValue(label: "Label", value: "Value")
                                               ],
                                               sku: String(UUID().uuidString.prefix(6)),
                                               imageURL: url)
        ]
    }
}
