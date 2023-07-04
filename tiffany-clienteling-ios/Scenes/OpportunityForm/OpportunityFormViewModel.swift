//
//  OpportunityFormViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-05.
//

import Combine
import Biodag
import MaisonKit

final class OpportunityFormViewModel: GenericForm.ViewModel<AnyFormData> {
    
    private let router: OpportunityFormRouter
    private var clientId : String
    private var opportunityId : String?
    private let onCancel: () -> Void
    private let onDone: (EditResult) -> Void
    
    @Published private(set) var isSaving = false
    
    @Inject private var adapter: OpportunitiesAdapter
    
    enum EditResult {
        case save(success: Bool, opportunityID: String)
//        case delete
    }
    
    private enum Labels {
        static let productSuccessText = MKLocalizedString("Product Added to opportunity", comment: "Text to show when the opportunity was created successfully")
    }
    
    init(router: OpportunityFormRouter,
         clientId: String,
         opportunityId: String? = nil,
         onCancel: @escaping () -> Void,
         onDone: @escaping (_ result: EditResult) -> Void = { _ in }) {
        self.router = router
        self.opportunityId = opportunityId
        self.clientId = clientId
        self.onCancel = onCancel
        self.onDone = onDone
        
        super.init(page: GenericForm.Page(id: "", sections: []), data: CurrentValueSubject(AnyFormData.init(data: [:])), router: router)
        
    }
    
    func didTapClose() {
        self.onCancel()
    }
    
    @MainActor
    func didTapSave() async {
        self.isSaving = true
        self.page = .loading(self.page.value)
        do {
            defer {
                self.isSaving = false
                self.page = .found(self.page.value!)
            }
            let opprtunityID = try await self.adapter.upsertOpportunity(clientID: self.clientId,
                                                     opportunityId: self.opportunityId,
                                                     data: self.data.value).value
            self.onDone(.save(success: true, opportunityID: opprtunityID))
        } catch {
            print(error)
        }
    }
    
    func didTapDelete(){
//        self.onDone(.delete)
    }
    
    func presentAddProductScreen() {
        self.router.presentAddProductScreen(opportunityId: opportunityId ?? ""){ didSave in
            if didSave{
                ToastView.show(text: Labels.productSuccessText, style: .success)
            }
        }
    }
    
    
    @MainActor
    func fetchDynamicForm() async {
        let stream = self.adapter.getOpprtunityForm(clientId: self.clientId, opportunityId: self.opportunityId)
            .mapErrorToResult { .failure(ErrorDisplayable($0)) }
            .values
        self.page = .loading(nil)
        for await result in stream {
            switch result {
            case .success(let displayable):
                if let page = displayable.structure.pages.first {
                    self.page = .found(.init(id: page.id, sections: page.sections))
                }
                self.data.value = displayable.data
                self.rules = displayable.structure.rules
            case .failure(let error):
                self.page = .failed(error)
            }
        }
    }
}
