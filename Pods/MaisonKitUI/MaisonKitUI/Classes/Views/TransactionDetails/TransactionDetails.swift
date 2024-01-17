// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

public struct TransactionDetails: View {

    /// A string representing the date of the transaction.
    /// The date should be formatted correctly for dates in the user's locale.
    private let date: String
    /// A string representing the amount of the transaction. This will be styled with a `title` style.
    /// This should be a price with a currency, formatted correctly.
    private let amount: String
    /// The transaction quantity; this represents the number of items in the transaction.
    private let quantity: InfoData
    /// Optional. A view to show next to the quantity of items. Usually this will be a transaction status like "complete" or "returned".
    private let tag: (any View)?
    /// The button that contains the transaction ID. This will contains the ID of the transation and it can be any view. Internally, this will be styled as a `tertiary` button.
    private let transactionIDButton: (any View)
    /// A view to be displayed as an accessory on the bottom edge of the transaction details
    private var accessory: (any View)?

    /// Creates a new `TransactionDetails` view with the given properties.
    /// - Parameters:
    ///   - date: A string representing the date of the transaction. The date should be formatted correctly before being passed into this initialiser.
    ///   - amount: A string representing the amount of the transaction. This should be a price with a currency, formatted correctly.
    ///   - quantity: The transaction quantity; this represents the number of items in the transaction.
    ///   - tag: Optional. A view to show next to the quantity of items. Usually this will be a transaction status like "complete" or "returned".
    ///   - transactionIDButton: The button that contains the transaction ID.
    ///   This will contains the ID of the transation and it can be any view. Internally, this will be styled as a `tertiary` button.
    ///   - location: A string representing the location of the transaction. Usually the store name.
    ///   - salesAssociate: A string representing the name of the sales associate who handled the transaction.
    public init<T: View>(date: String,
                         amount: String,
                         quantity: InfoData,
                         tag: (any View)? = nil,
                         transactionIDButton: T,
                         location: String,
                         salesAssociate: String) {
        self.date = date
        self.amount = amount
        self.quantity = quantity
        self.tag = tag
        self.transactionIDButton = transactionIDButton
        self.accessory = {
            HStack(spacing: 20) {
                Info(icon: .styledImage(identifier: "icon-location"), value: location)
                Info(icon: .styledImage(identifier: "icon-clients"), value: salesAssociate)
            }
        }()
    }

    /// Creates a new `TransactionDetails` view with the given properties.
    /// - Parameters:
    ///   - date: A string representing the date of the transaction. The date should be formatted correctly before being passed into this initialiser.
    ///   - amount: A string representing the amount of the transaction. This should be a price with a currency, formatted correctly.
    ///   - quantity: The transaction quantity; this represents the number of items in the transaction.
    ///   - tag: Optional. A view to show next to the quantity of items. Usually this will be a transaction status like "complete" or "returned".
    ///   - transactionIDButton: The button that contains the transaction ID.
    ///   This will contains the ID of the transation and it can be any view. Internally, this will be styled as a `tertiary` button.
    ///   - accessory: Accessory to display any type of views it's mainly added for information
    public init<T: View, TransactionButton: View>(date: String,
                                                  amount: String,
                                                  quantity: InfoData,
                                                  tag: (any View)? = nil,
                                                  transactionIDButton: TransactionButton,
                                                  accessory: () -> T ) {
        self.date = date
        self.amount = amount
        self.quantity = quantity
        self.tag = tag
        self.transactionIDButton = transactionIDButton
        self.accessory = accessory()
    }

    /// Creates a new `TransactionDetails` view with the given
    /// - Parameters:
    ///   - date: A string representing the date of the transaction. The date should be formatted correctly before being passed into this initialiser.
    ///   - amount: A string representing the amount of the transaction. This should be a price with a currency, formatted correctly.
    ///   - quantity: The transaction quantity; this represents the number of items in the transaction.
    ///   - tag: Optional. A view to show next to the quantity of items. Usually this will be a transaction status like "complete" or "returned".
    ///   - transactionIDButton: The button that contains the transaction ID.
    ///   This will contains the ID of the transation and it can be any view. Internally, this will be styled as a `tertiary` button.
    public init<TransactionButton: View>(date: String,
                                         amount: String,
                                         quantity: InfoData,
                                         tag: (any View)? = nil,
                                         transactionIDButton: TransactionButton) {
        self.date = date
        self.amount = amount
        self.quantity = quantity
        self.tag = tag
        self.transactionIDButton = transactionIDButton
        self.accessory = nil
    }

    public var body: some View {
        StylableGroup("transaction-details") {
            VStack(alignment: .center, spacing: 0) {
                Text.body(self.date)
                    .padding(.bottom, 7)

                Text.title(self.amount)
                    .padding(.bottom, 4)

                HStack(spacing: 10) {
                    switch self.quantity.style {
                    case .label(let label):
                        Info(label: label,
                             value: self.quantity.value,
                             variant: self.quantity.variant)
                    case .icon(let icon):
                        Info(icon: icon,
                             value: self.quantity.value,
                             variant: self.quantity.variant)
                    case .none:
                        Info(infoValue: self.quantity.value, variant: self.quantity.variant)
                    }
                    self.tag?.eraseToAnyView()
                }
                .padding(.bottom, 9)

                self.transactionIDButton.eraseToAnyView()
                    .buttonStyle(.tertiary)
                self.accessory?.eraseToAnyView()
            }
        }
    }
}

#if DEBUG
struct TransactionDetails_Previews: PreviewProvider {
    static var previews: some View {
        VStack {
            TransactionDetails(date: "Date",
                               amount: "Amount",
                               quantity: InfoData(icon: .system(name: "star"), value: "12"),
                               tag: Tag(title: "Available", variant: "available").tagStyle(.status()),
                               transactionIDButton: Button(title: "transactionId", icon: .system(name: "star"), action: { }),
                               location: "location",
                               salesAssociate: "sales associate")
            TransactionDetails(date: "Date",
                               amount: "Amount",
                               quantity: InfoData(icon: .system(name: "star"), value: "12"),
                               transactionIDButton: Button(title: "transactionId", icon: .system(name: "star"), action: { }),
                               location: "location",
                               salesAssociate: "sales associate")
            TransactionDetails(date: "Date",
                               amount: "Amount",
                               quantity: InfoData(icon: .system(name: "star"), value: "12"),
                               transactionIDButton: Button(title: "transactionId", icon: .system(name: "star"), action: { }))
        }
        .fixedSize()
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
