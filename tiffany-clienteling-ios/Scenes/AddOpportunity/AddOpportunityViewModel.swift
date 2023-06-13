//
//  AddOpportunityViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-05.
//

import Combine
import Biodag
import MaisonKit

final class AddOpportunityViewModel: GenericForm.ViewModel<AnyFormData> {

    private let router: GenericFormRouter
    private var opportunityId : String?
    @Inject private var adapter: AddOpportunityAdapter
//    private var cancellables = Set<AnyCancellable>()
    
//    @Published private(set) var displayable: ResultState<FormOpportunityDisplayable, ErrorDisplayable> = .waiting
    
    init(router: GenericFormRouter, opportunityId: String?) {
        self.router = router
        self.opportunityId = opportunityId
        
        super.init(page: GenericForm.Page(id: "", sections: []), data: CurrentValueSubject(AnyFormData.init(data: [:])), router: router)
        
    }
    
    func presentNewOpportunityForm() {
    }
    
    func prepareForm(){
        
        adapter.getOpprtunityForm(opportunityId: opportunityId)
            .mapErrorToResult({ error in
                return .failure(ErrorDisplayable(error))
            })
            .map({ [weak self] result in
                switch result{
                case .success(let response):
                    self?.data.value = response.data
                    self?.rules = response.rules
                    return .found(response.page)
                case .failure(let error):
                    return .failed(error)
                }
            
        }).assign(to: &self.$page)
        
        
        
        
//        self.adapter.getDynamicOpportunityFormFields()
        
//        self.adapter.getDynamicOpportunityFormFields().flatMap({ [weak self] form in
//            self?.data.value = form.data
//            self?.rules = form.rules
//            return form.page
//        })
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
