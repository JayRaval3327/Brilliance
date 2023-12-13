//
//  OpportunitiesFilterData.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-12-04.
//

import Foundation
import MaisonKit
import MaisonKitUI

struct OpportunitiesFilterData {
    var type: SelectionListItem?
    var startDate: DateContext?
    var endDate: DateContext?
    var status: SelectionListItem?
    var hasProducts: SelectionListItem?
    
    enum FieldID {
        static let type = "type"
        static let startDate = "startDate"
        static let endDate = "endDate"
        static let status = "status"
        static let hasProducts = "hasProducts"
    }
    
    enum Labels {
        static let typeFieldTitle = MKLocalizedString("opportunities-filter-form.field.type.title",
                                                      comment: "Title for opportunities filter form type field")
        
        static let typeOptionGeneralTitle = MKLocalizedString("opportunities-type.general.title",
                                                              comment: "Title for opportunities type general option")
        
        static let typeOptionHighJewelryTitle = MKLocalizedString("opportunities-type.high-jewelery.title",
                                                                  comment: "Title for opportunities type high jewelry option")
        
        static let typeOptionLnETitle = MKLocalizedString("opportunities-type.l&e.title",
                                                          comment: "Title for opportunities type l&e option")
        
        static let startDateFieldTitle = MKLocalizedString("opportunities-filter-form.field.startdate.title",
                                                           comment: "Title for opportunities filter form start date field")
        
        static let endDateFieldTitle = MKLocalizedString("opportunities-filter-form.field.enddate.title",
                                                         comment: "Placeholder for opportunities filter form end date field")
        
        static let statusFieldTitle = MKLocalizedString("opportunities-filter-form.field.status.title",
                                                      comment: "Title for opportunities filter form status field")
        
        static let statusOptionClosedLostTitle = MKLocalizedString("opportunities-status.closed-lost.title",
                                                              comment: "Title for opportunities status closed lost option")
        
        static let statusOptionClosedWonTitle = MKLocalizedString("opportunities-status.closed-won.title",
                                                              comment: "Title for opportunities status closed won option")
        
        static let statusOptionIntentToPurchaseTitle = MKLocalizedString("opportunities-status.intent-to-purchase.title",
                                                              comment: "Title for opportunities status intent to purchase option")
        
        static let hasProductsFieldTitle = MKLocalizedString("opportunities-filter-form.field.has-products.title",
                                                      comment: "Title for opportunities filter form status field")
        
        static let hasProductsOptionAllTitle = MKLocalizedString("opportunities-has-products.all.title",
                                                              comment: "Title for opportunities products all option")
        
        static let hasProductsOptionYesTitle = MKLocalizedString("opportunities-has-products.yes.title",
                                                              comment: "Title for opportunities products yes option")
        
        static let hasProductsOptionNoTitle = MKLocalizedString("opportunities-has-products.no.title",
                                                              comment: "Title for opportunities products no option")
        
    }
    
    init(type: SelectionListItem? = nil,
         startDate: Date? = nil,
         endDate: Date? = nil,
         status: SelectionListItem? = nil,
         hasProducts: SelectionListItem? = nil) {
        self.type = type
        self.status = status
        self.hasProducts = hasProducts
        
        if let startDate {
            self.startDate = DateContext(date: startDate, isDateOnly: true)
        }
        if let endDate {
            self.endDate = DateContext(date: endDate, isDateOnly: true)
        }
    }
    
    func getFilterPage() -> GenericForm.Page<OpportunitiesFilterData> {
        let section: [GenericForm.Section<OpportunitiesFilterData>] = [
            .init(fields: [
                .inlineSingleSelection(id: FieldID.type,
                                       title: Labels.typeFieldTitle,
                                       items: self.typePicklistOptions,
                                       keyPath: \.type),
                .date(id: FieldID.startDate,
                      title: Labels.startDateFieldTitle,
                      keyPath: \.startDate),
                .date(id: FieldID.endDate,
                      title: Labels.endDateFieldTitle,
                      validator: self.endDateValidor,
                      keyPath: \.endDate),
                .inlineSingleSelection(id: FieldID.status,
                                       title: Labels.statusFieldTitle,
                                       items: statusPicklistOptions,
                                       keyPath: \.status),
                .inlineSingleSelection(id: FieldID.hasProducts,
                                       title: Labels.hasProductsFieldTitle,
                                       items: hasProductsPicklistOptions,
                                       keyPath: \.hasProducts)
            ])
        ]
        return GenericForm.Page(id: UUID().uuidString, sections: section)
    }
    func getFilterPageAnyFormData() -> GenericForm.Page<AnyFormData> {
        let section: [GenericForm.Section<AnyFormData>] = [
            .init(fields: [
                .inlineSingleSelection(id: FieldID.type,
                                       title: Labels.typeFieldTitle,
                                       items: self.typePicklistOptions,
                                       keyPath: \.type),
                .date(id: FieldID.startDate,
                      title: Labels.startDateFieldTitle,
                      keyPath: \.startDate),
                .date(id: FieldID.endDate,
                      title: Labels.endDateFieldTitle,
                      validator: self.endDateValidor,
                      keyPath: \.endDate),
                .inlineSingleSelection(id: FieldID.status,
                                       title: Labels.statusFieldTitle,
                                       items: statusPicklistOptions,
                                       keyPath: \.status),
                .inlineSingleSelection(id: FieldID.hasProducts,
                                       title: Labels.hasProductsFieldTitle,
                                       items: hasProductsPicklistOptions,
                                       keyPath: \.hasProducts)
            ])
        ]
        return GenericForm.Page(id: UUID().uuidString, sections: section)
    }
    private var endDateValidor: Validation<Date?> {
        return Validation(closure: { date in
            if let date { return date <= .now  }
            return true
        }, showIndicator: false)
    }
    
    private let typePicklistOptions: [SelectionListItem] = [
        .init(id: "general", title: Labels.typeOptionGeneralTitle),
        .init(id: "high jewelry", title: Labels.typeOptionHighJewelryTitle),
        .init(id: "l&e", title: Labels.typeOptionLnETitle)
    ]
    
    private let statusPicklistOptions: [SelectionListItem] = [
        .init(id: "closedlost", title: Labels.statusOptionClosedLostTitle),
        .init(id: "closedwon", title: Labels.statusOptionClosedWonTitle),
        .init(id: "intenttopurchase", title: Labels.statusOptionIntentToPurchaseTitle)
    ]
    
    private let hasProductsPicklistOptions: [SelectionListItem] = [
        .init(id: "all", title: Labels.hasProductsOptionAllTitle),
        .init(id: "yes", title: Labels.hasProductsOptionYesTitle),
        .init(id: "no", title: Labels.hasProductsOptionNoTitle)
    ]
}
