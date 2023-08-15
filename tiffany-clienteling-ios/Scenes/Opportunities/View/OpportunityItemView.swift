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
    
    private let clientOpportunity: ClientOpportunity
    private let amountWithCurrency: String
    
    init(clientOpportunity: ClientOpportunity) {
        self.clientOpportunity = clientOpportunity
        
        amountWithCurrency = CurrencyConvertable(fractionalUnitAmount: self.clientOpportunity.amount?.value ?? 0,
                                                 numberOfFractionalUnitsInMonetaryUnit: self.clientOpportunity.amount?.divisor ?? 0,
                                                 currencyCode: self.clientOpportunity.amount?.currency ?? "USD").toString()
    }
    
    var body: some View {
        StylableGroup("list-row") {
            VStack(alignment: .leading, spacing: 5.0) {
                HStack(spacing: 5.0) {
                    Text(verbatim: self.clientOpportunity.name)
                        .style("title")
                    
                    if let tag = clientOpportunity.stageName {
                        Tag(title: tag)
                            .tagStyle(.secondary)
                    }
                    
                    Spacer()
                    MaisonKitImage(source: .styledImage(identifier: "icon-right"))
                        .frame(width: 20, height: 20)
                }
                
                if let description = clientOpportunity.type {
                    Text(description.isEmpty ? "N/A" : description)
                        .multilineTextAlignment(.leading)
                        .style("body")
                        .minimumScaleFactor(0.8)
                }
                
                HStack(spacing: 5.0) {
                    MaisonKitImage(source: .disk(name: "icon-opportunity-product", bundle: .main))
                        .frame(width: 20, height: 20)
                    Text(verbatim: amountWithCurrency)
                        .style("title")
                    Spacer()
                }
            }
            .padding(.bottom, 5)
        }
    }
    
}
