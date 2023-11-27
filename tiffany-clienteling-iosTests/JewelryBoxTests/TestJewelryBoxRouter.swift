//
//  TestJewelryBoxRouter.swift
//  tiffany-clienteling-iosTests
//
//  Created by Yona Harel on 27/11/2023.
//

import Foundation
import MaisonKit
@testable import tiffany_clienteling_ios

final class TestJewelryBoxRouter: JewelryBoxRouter {
    func presentPurchaseSort(sortItems: [MaisonKit.SortItem], selectedSortValue: MaisonKit.SelectedSortValue?, onDone: @escaping (String?) -> Void) {}
    
    func presentOrderDetails(orderID: String) {}
    
    func presentJewelryFilter(filterData: tiffany_clienteling_ios.JewelryBoxFilterData?, onDone: @escaping (tiffany_clienteling_ios.JewelryBoxFilterData?) -> Void) {
        onDone(self.returnedFilterData)
    }
    
    var returnedFilterData: JewelryBoxFilterData?
}
