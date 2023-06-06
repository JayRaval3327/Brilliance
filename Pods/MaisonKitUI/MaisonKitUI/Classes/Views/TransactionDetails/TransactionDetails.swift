// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

public struct TransactionDetails: View {

    /// The transaction date. This will be styled with a `body` style.
    private let date: String

    /// The transaction amount. This will be styled with a `title` style.
    private let amount: String

    /// The transaction quantity. This is an info component. to be replaced later.
    private let quantity: Info

    /// The transaction Tag. This is a Tag component. to be replaced later.
    private let tag: (any View)?

    /// The TransctionId button. This will contains the id of the transation and it can be any ty
    private let transactionIdButton: (any View)

    /// The  accessory used to hold any type of views
    private var accessory: (any View)?

    /// Creates a new `TransactionDetails` view with the given
    /// - Parameters:
    ///   - date: : A string representing the date of the transaction.
    ///   - amount: : A string representing the amount of the transaction.
    ///   - quantity: : An info component to dsiplat the quantity..
    ///   - tag: Optional. Used for tag but also it can be any view
    ///   - transactionIdButton: : A generic type representing the transaction id which should be button.
    ///   - location: : A string representing the location of the transaction.
    ///   - salesAssociate:A string representing the name of the sales associate who handled the transaction.
    public init<T: View>(date: String, amount: String, quantity: Info, tag: (any View)? = nil, transactionIdButton: T, location: String, salesAssociate: String) {
        self.date = date
        self.amount = amount
        self.quantity = quantity
        self.tag = tag
        self.transactionIdButton = transactionIdButton
        self.accessory = {
            HStack(spacing: 20) {
                Info(icon: .styledImage(identifier: "icon-location"), value: location)
                Info(icon: .styledImage(identifier: "button-tabbar[disabled]_icon-clients"), value: salesAssociate)
            }
        }()
    }

    /// Creates a new `TransactionDetails` view with the given
    /// - Parameters:
    ///   - date: : A string representing the date of the transaction.
    ///   - amount: : A string representing the amount of the transaction.
    ///   - quantity: : An info component to dsiplat the quantity..
    ///   - tag: Optional. Used for tag but also it can be any view
    ///   - transactionIdButton: : A generic type representing the transaction id which should be button.
    ///   - accessory: Accessory to display any type of views it's mainly added for information
    public init<T: View>(date: String, amount: String, quantity: Info, tag: (any View)? = nil, transactionIdButton: (any View), accessory: () -> T ) {
        self.date = date
        self.amount = amount
        self.quantity = quantity
        self.tag = tag
        self.transactionIdButton = transactionIdButton
        self.accessory = accessory()
    }

    /// Creates a new `TransactionDetails` view with the given
    /// - Parameters:
    ///   - date: : A string representing the date of the transaction.
    ///   - amount: : A string representing the amount of the transaction.
    ///   - quantity: : An info component to dsiplat the quantity..
    ///   - tag: Optional. Used for tag but also it can be any view
    ///   - transactionIdButton: : A generic type representing the transaction id which should be button.
    public init(date: String, amount: String, quantity: Info, tag: (any View)? = nil, transactionIdButton: (any View)) {
        self.date = date
        self.amount = amount
        self.quantity = quantity
        self.tag = tag
        self.transactionIdButton = transactionIdButton
        self.accessory = nil
    }

    public var body: some View {
        StylableGroup("transaction-details") {
            VStack(alignment: .center, spacing: 0) {
                Text(date)
                    .style("body")
                    .padding(.bottom, 7)

                Text(amount)
                    .style("title")
                    .padding(.bottom, 4)

                HStack(spacing: 10) {
                    self.quantity
                    if let tag {
                        tag.eraseToAnyView()
                    }
                }
                .padding(.bottom, 9)

                self.transactionIdButton.eraseToAnyView()
                    .buttonStyle(.tertiary)
                if let accessory {
                    accessory.eraseToAnyView()
                }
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
                               quantity: Info(icon: .styledImage(identifier: "button-tabbar[disabled]_icon-products"), value: "12"),
                               tag: Tag(title: "Available", variant: "available").tagStyle(.status()),
                               transactionIdButton: Button(title: "transactionId", icon: .styledImage(identifier: "icon-search"), action: { }),
                               location: "location",
                               salesAssociate: "sales associate")
            TransactionDetails(date: "Date",
                               amount: "Amount",
                               quantity: Info(icon: .styledImage(identifier: "button-tabbar[disabled]_icon-products"), value: "12"),
                               transactionIdButton: Button(title: "transactionId", icon: .styledImage(identifier: "icon-search"), action: { }),
                               location: "location",
                               salesAssociate: "sales associate")
            TransactionDetails(date: "Date",
                               amount: "Amount",
                               quantity: Info(icon: .styledImage(identifier: "button-tabbar[disabled]_icon-products"), value: "12"),
                               transactionIdButton: Button(title: "transactionId", icon: .styledImage(identifier: "icon-search"), action: { }))
        } .fixedSize()
            .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
