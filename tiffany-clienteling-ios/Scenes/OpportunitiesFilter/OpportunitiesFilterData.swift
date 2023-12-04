//
//  OpportunitiesFilterData.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-12-04.
//

import Foundation
import MaisonKit

struct OpportunitiesFilterData {
    var startDate: DateContext?
    var endDate: DateContext?
    
    init(startDate: DateContext? = nil, endDate: DateContext? = nil) {
        self.startDate = startDate
        self.endDate = endDate
    }
}
