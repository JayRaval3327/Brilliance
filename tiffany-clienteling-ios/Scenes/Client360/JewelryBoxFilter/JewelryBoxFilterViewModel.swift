// 
//  JewelryBoxFilterViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-09-22.
//

import Combine
import Biodag
import MaisonKit

final class JewelryBoxFilterViewModel: GenericForm.ViewModel<JewelryBoxFilterData> {
    
    private let router: JewelryBoxFilterRouter
    @Inject private var adapter: JewelryBoxAdapter
    
    private let onDone: (_ startDate: Date?, _ endDate: Date?) -> Void
    private let onCancel: () -> Void
    
    init(router: JewelryBoxFilterRouter,
         startDate: Date?,
         endDate: Date?,
         onCancel: @escaping () -> Void,
         onDone: @escaping (_ startDate: Date?, _ endDate: Date?) -> Void) {
        self.router = router
        self.onDone = onDone
        self.onCancel = onCancel
        super.init(page: GenericForm.Page(id: "", sections: []),
                   data: CurrentValueSubject(JewelryBoxFilterData(startDate: startDate, endDate: endDate)),
                   router: router)
    }
    
    func prepareForm() {
        self.page = .found(self.data.value.getFilterPage())
    }
    
    private enum FilterFormFieldKeys {
        static let startDate = "startDate"
        static let endDate = "endDate"
    }
    
    func didTapCancel() {
        self.onCancel()
    }
    
    func saveFilter() {
        self.page = .loading(self.page.value)
        let data = self.data.value
        self.onDone(data.startDate?.date, data.endDate?.date)
    }
}
