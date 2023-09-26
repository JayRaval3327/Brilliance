// 
//  JewelryBoxFilterViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-09-22.
//

import Combine
import Biodag
import MaisonKit

final class JewelryBoxFilterViewModel: GenericForm.ViewModel<AnyFormData> {
    
    private let router: JewelryBoxFilterRouter
    @Inject private var adapter: JewelryBoxAdapter
    
    init(router: JewelryBoxFilterRouter) {
        self.router = router
        super.init(page: GenericForm.Page(id: "", sections: []), data: CurrentValueSubject(AnyFormData.init(data: [:])), router: router)
    }
    
    func prepareForm() {
        adapter.getFilterForm()
            .mapErrorToResult({ error in
                return .failure(ErrorDisplayable(error))
            })
            .map({ [weak self] result in
                switch result {
                case .success(let response):
                    self?.data.value = response.data
                    self?.rules = response.rules
                    return .found(response.page)
                case .failure(let error):
                    return .failed(error)
                }
            }).assign(to: &self.$page)
    }
    
    func saveFilter() {
        self.page = .loading(self.page.value)
        let data = self.data.value
        print(data)
        print(data.data)
//        self.adapter.getFilterDates(data: data)
    }
}
