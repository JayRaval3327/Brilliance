//
//  OpportunitiesFilterData.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-12-04.
//

import Foundation
import MaisonKit

struct OpportunitiesFilterData {
    var type: String?
    var startDate: DateContext?
    var endDate: DateContext?
    var status: String?
    var hasProducts: Bool?
    
    init(type: String? = nil, startDate: DateContext? = nil, endDate: DateContext? = nil, status: String? = nil, hasProducts: Bool? = nil) {
        self.type = type
        self.startDate = startDate
        self.endDate = endDate
        self.status = status
        self.hasProducts = hasProducts
    }
}
