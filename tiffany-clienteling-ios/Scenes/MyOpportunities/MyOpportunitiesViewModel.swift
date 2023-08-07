// 
//  MyOpportunitiesViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-08-07.
//

import Combine
import Biodag
import MaisonKit

final class MyOpportunitiesViewModel: ObservableObject {
    
    @Published private(set) var clientOpportunities: ResultState<ClientOpportunitiesDisplayable, ErrorDisplayable> = .waiting
    
    private let router: MyOpportunitiesRouter
    private let clientId: String
    @Inject private var adapter: OpportunitiesAdapter
    
    private enum Labels {
        static let deleteSuccessText = MKLocalizedString("opprtunity-details.delete.success",
                                                         comment: "Text to show when the opportunity was deleted successfully")
    }
    
    private var task: Task<Void, Never>?
    
    init(router: MyOpportunitiesRouter) {
        self.router = router
        self.clientId = "0011D00001A74AbQAJ"
    }
    
    func presentNewOpportunityForm() {
        self.router.presentCreateNewOpportunityScreen(clientId: clientId) {[weak self] didSave, opportunityID in
            guard let self = self else { return }
            if didSave {
                self.presentOpportunityProducts(opportunityID: opportunityID)
            }
        }
    }
    
    func presentOpportunityProducts(opportunityID: String) {
        self.router.presentOpportunityProducts(opportunityID: opportunityID) {
            self.presentOpportunityDetailsScreen(opportunityID: opportunityID)
        }
    }
    
    func getOpportunities() {
        fetchOpprtunities()
    }
    
    func didTapOpportunity(opportunityID: String) {
        presentOpportunityDetailsScreen(opportunityID: opportunityID)
    }
    
    func presentOpportunityDetailsScreen(opportunityID: String) {
        self.router.presentOpportunityDetailsScreen(clientId: clientId, opportunityId: opportunityID) {[weak self] didDelete in
            if didDelete {
                self?.getOpportunities()
                ToastView.show(text: Labels.deleteSuccessText, style: .success)
            }
        }
    }
    
    private func fetchOpprtunities() {
        self.clientOpportunities = .loading(self.clientOpportunities.value)
        self.task = Task { @MainActor in
            let stream = self.adapter.fetchClientOpportunities(for: self.clientId)
                .mapErrorToResult { .failure(ErrorDisplayable($0)) }
                .values
            for await result in stream {
                self.clientOpportunities = .fromResult(result: result)
            }
            self.task = nil
        }
    }
    
    deinit {
        self.task?.cancel()
    }
}
