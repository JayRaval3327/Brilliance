//
//  JewelryBoxFilterData.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-09-26.
//

import Foundation
import MaisonKit

struct JewelryBoxFilterData {
    var startDate: DateContext?
    var endDate: DateContext?
    
    enum FilterFormLabels {
        static let startDateFieldTitle = MKLocalizedString("filter-form.field.startdate.title",
                                                       comment: "Title for appointment form store field")
        static let endDateFieldTitle = MKLocalizedString("filter-form.field.enddate.title",
                                                             comment: "Placeholder for appointment form store field")
    }
    init(startDate: Date?, endDate: Date?) {
        if let startDate = startDate {
            self.startDate = DateContext(date: startDate, isDateOnly: true)
        }
        if let endDate = endDate {
            self.startDate = DateContext(date: endDate, isDateOnly: true)
        }
    }
    
    func getFilterPage() -> GenericForm.Page<JewelryBoxFilterData> {
        let section: [GenericForm.Section<JewelryBoxFilterData>] = [
            .init(fields: [
                .date(id: "StartDate",
                      title: FilterFormLabels.startDateFieldTitle,
                      keyPath: \.startDate),
                .date(id: "EndDate",
                      title: FilterFormLabels.endDateFieldTitle,
                      keyPath: \.endDate)
            ])
        ]
        return GenericForm.Page(id: UUID().uuidString, sections: section)
    }
}
