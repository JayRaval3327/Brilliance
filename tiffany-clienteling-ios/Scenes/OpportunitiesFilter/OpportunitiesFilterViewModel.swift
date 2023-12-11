//
//  OpportunitiesFilterViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-12-06.
//

import Combine
import MaisonKit

final class OpportunitiesFilterViewModel: GenericForm.ViewModel<AnyFormData> {
    
    private let router: OpportunitiesFilterRouter
    private let onDone: (AnyFormData) -> Void
    private let onCancel: () -> Void
    
    init(router: OpportunitiesFilterRouter, 
         filterForm: DynamicFormDisplayable,
         onDone: @escaping (AnyFormData?) -> Void, onCancel: @escaping () -> Void) {
        self.router = router
        self.onDone = onDone
        self.onCancel = onCancel
        super.init(page: filterForm.page,
                   data: CurrentValueSubject(filterForm.data),
                   rules: filterForm.rules,
                   isReadOnly: false, 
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
}
