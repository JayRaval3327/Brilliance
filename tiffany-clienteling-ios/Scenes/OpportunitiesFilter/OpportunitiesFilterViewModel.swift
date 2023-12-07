//
//  OpportunitiesFilterViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-12-06.
//

import Combine
import MaisonKit

final class OpportunitiesFilterViewModel: GenericForm.ViewModel<OpportunitiesFilterData> {
    
    private let router: OpportunitiesFilterRouter
    let filterData: OpportunitiesFilterData?
    private let onDone: (OpportunitiesFilterData) -> Void
    private let onCancel: () -> Void
    
    init(router: OpportunitiesFilterRouter, filterData: OpportunitiesFilterData?, onDone: @escaping (OpportunitiesFilterData) -> Void, onCancel: @escaping () -> Void) {
        self.router = router
        self.filterData = filterData
        self.onDone = onDone
        self.onCancel = onCancel
        
        super.init(page: GenericForm.Page(id: "", sections: []),
                   data: CurrentValueSubject(OpportunitiesFilterData(type: filterData?.type,
                                                                     startDate: filterData?.startDate?.date,
                                                                     endDate: filterData?.endDate?.date,
                                                                     status: filterData?.status,
                                                                     hasProducts: filterData?.hasProducts)),
                   router: router)
    }
    
    func logViewAnalytics() {
        Analytics.log(OpportunitiesFilterViewedEvent())
    }
    
    func didTapCancel() {
        self.onCancel()
    }
    
    func didTapDone() {
        self.onDone(self.data.value)
    }
    
    func prepareForm() {
        self.page = .found(self.data.value.getFilterPage())
    }
}
