//
//  OpportunityItemView.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-14.
//

import SwiftUI
import StylableSwiftUI
import MaisonKit
import MaisonKitUI

struct OpportunityItemView: View {
    
    private let title: String
    private let subTitle: String
    private let amount: Double
    private let tag: String
    private let amountWithCurrency : String
    
    init(title: String, subTitle: String, amount: Double, tag: String) {
        self.title = title
        self.subTitle = subTitle
        self.amount = amount
        self.tag = tag
        
        amountWithCurrency = CurrencyConvertable(fractionalUnitAmount: Int(amount),
                                         numberOfFractionalUnitsInMonetaryUnit: 0,
                                                 currencyCode: "EUR").toString()
    }
    
    var body: some View {
        StylableGroup("list-row") {
            VStack(alignment: .leading, spacing: 5.0) {
                HStack(spacing: 5.0) {
                    Text(verbatim: self.title)
                        .style("title")
                    if !tag.isEmpty{
                        Tag(title: self.tag)
                            .tagStyle(.secondary)
                    }
                    
                    Spacer()
                    MaisonKitImage(source: .styledImage(identifier: "icon-right"))
                        .frame(width: 20, height: 20)
                }
                if !subTitle.isEmpty{
                    Text(verbatim: self.subTitle)
                        .multilineTextAlignment(.leading)
                        .style("body")
                        .minimumScaleFactor(0.8)
                }
                
                HStack(spacing: 5.0){
                    MaisonKitImage(source: .disk(name: "icon-opportunity-product", bundle: .main))
                        .frame(width: 20, height: 20)
                    Text(verbatim: amountWithCurrency) // \(String(format: "%.1f", amount))
                        .style("title")
                    Spacer()
                }
            }
            .padding(.bottom,5)
        }
    }
    
}


struct OpportunityItemView_Preview: PreviewProvider {
    static var previews: some View {
        OpportunityItemView(title: "abcdefg",
                            subTitle: "asdasd",
                            amount: 1200,
                            tag: "Intent to purchase")
        .environmentObject(Stylist.create())
    }
}


