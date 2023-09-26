// 
//  JewelryBoxFilterViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-09-22.
//

import Combine
import Biodag
import MaisonKit

struct JewelryBoxFilterData {
    var startDate: Date?
    var endDate: Date?
}

final class JewelryBoxFilterViewModel: GenericForm.ViewModel<JewelryBoxFilterData> {
    
    private let router: JewelryBoxFilterRouter
    @Inject private var adapter: JewelryBoxAdapter
    
    init(router: JewelryBoxFilterRouter, startDate: Date?, endDate: Date?) {
        self.router = router
        super.init(page: GenericForm.Page(id: "", sections: []),
                   data: CurrentValueSubject(JewelryBoxFilterData(startDate: startDate, endDate: endDate)),
                   router: router)
    }
    
    func prepareForm() {
//        adapter.getFilterForm()
//            .mapErrorToResult({ error in
//                return .failure(ErrorDisplayable(error))
//            })
//            .map({ [weak self] result in
//                switch result {
//                case .success(let response):
//                    self?.data.value = response.data
//                    self?.rules = response.rules
//                    return .found(response.page)
//                case .failure(let error):
//                    return .failed(error)
//                }
//            }).assign(to: &self.$page)
//        self.page = .found(.init(id: "", sections: [.init(fields: [.date(id: <#T##FieldID#>, title: <#T##String?#>, keyPath: \.)])]))
    }
    
    func saveFilter() {
        self.page = .loading(self.page.value)
        let data = self.data.value
        print(data)
//        print(data./*v*/)
//        self.adapter.getFilterDates(data: data)
    }
}
