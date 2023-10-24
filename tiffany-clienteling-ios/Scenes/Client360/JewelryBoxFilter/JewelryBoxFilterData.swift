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
    
    private enum Labels {
        static let startDateFieldTitle = MKLocalizedString("filter-form.field.startdate.title",
                                                       comment: "Title for appointment form store field")
        static let endDateFieldTitle = MKLocalizedString("filter-form.field.enddate.title",
                                                             comment: "Placeholder for appointment form store field")
    }

    private enum FilterFormFieldKeys {
        static let startDate = "startDate"
        static let endDate = "endDate"
    }

    init(startDate: Date?, endDate: Date?) {
        if let startDate {
            self.startDate = DateContext(date: startDate, isDateOnly: true)
        }
        if let endDate {
            self.endDate = DateContext(date: endDate, isDateOnly: true)
        }
    }
    
    func getFilterPage() -> GenericForm.Page<JewelryBoxFilterData> {
        let section: [GenericForm.Section<JewelryBoxFilterData>] = [
            .init(fields: [
                .date(id: FilterFormFieldKeys.startDate,
                      title: Labels.startDateFieldTitle,
                      keyPath: \.startDate),
                .date(id: FilterFormFieldKeys.endDate,
                      title: Labels.endDateFieldTitle,
                      validator: self.endDateValidor,
                      keyPath: \.endDate)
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
}

extension JewelryBoxFilterData {
    var filterBadge: String? {
        let selectedFiltersCount = [self.endDate, self.startDate].count { $0 != nil }
        return selectedFiltersCount == 0 ? nil : "\(selectedFiltersCount)"
    }
}

extension Collection {
    func count(where closure: @escaping (Element) -> Bool) -> Int {
        self.lazy.filter(closure).count
    }
}
