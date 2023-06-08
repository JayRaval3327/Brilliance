//
//  AddOpportunityViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-05.
//

import Combine
import Biodag
import MaisonKit

final class AddOpportunityViewModel: GenericFormViewModel<AddOpportunityFormData> {

    private let router: AddOpportunityRouter
    private let clientId: String
    @Inject private var adapter: MockOpportunityFormAdapter
//    private var cancellables = Set<AnyCancellable>()
    
//    @Published private(set) var displayable: ResultState<FormOpportunityDisplayable, ErrorDisplayable> = .waiting
    
    init(router: AddOpportunityRouter, clientId: String) {
        self.router = router
        self.clientId = clientId
        
        let data = AddOpportunityFormData()
        super.init(data: data, router: router)
    }
    
    func presentNewOpportunityForm() {
        self.router.presentAddOpportunityScreen()
    }
    
    func prepareForm(){
//        self.adapter.getDynamicOpportunityFormFields()
        
        self.adapter.getDynamicOpportunityFormFields().flatMap({ [weak self] form in
//            self?.data.value = form.data
//            self?.rules = form.rules
//            return form.page
        })
//        .assign(to: &self.$page)
//        .eraseToAnyPublisher()
//            .mapResultState { [weak self] form in
//                self?.data.value = form.data
//                self?.rules = form.rules
//                return form.page
//            }
//            .assign(to: &self.$page)
    }
}
