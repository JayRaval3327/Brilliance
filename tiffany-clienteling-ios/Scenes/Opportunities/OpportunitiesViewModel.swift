// 
//  OpportunitiesViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 01/06/2023.
//

import Combine
import Biodag
import MaisonKit

@MainActor
final class OpportunitiesViewModel: ObservableObject {
    
    @Published private(set) var clientOpportunities: ResultState<[OpportunityDisplayable], ErrorDisplayable> = .waiting
    
    @Published private(set) var opportunities: [OpportunityDisplayable]?
    private let router: OpportunitiesRouter
    private let clientId: String?
    private var filterData: OpportunitiesFilterData?
    @Inject private var adapter: OpportunitiesAdapter
    
    private enum Labels {
        static let deleteSuccessText = MKLocalizedString("opprtunity-details.delete.success",
                                                         comment: "Text to show when the opportunity was deleted successfully")
    }
    
    private var task: Task<Void, Never>?
    
    init(router: OpportunitiesRouter,
         clientId: String?) {
        self.router = router
        self.clientId = clientId
    }
    
    func logViewAnalytics() {
        Analytics.log(OpportunitiesViewedEvent())
    }
    
    func presentNewOpportunityForm() {
        self.router.presentCreateNewOpportunityScreen(clientId: clientId) {[weak self] opportunityID in
            guard let self = self else { return }
            if let opportunityID {
                self.fetchClientOpprtunities()
                self.presentOpportunityDetailsScreen(opportunityID: opportunityID)
            }
        }
    }
    
    func presentOpportunityProducts(opportunityID: String) {
        self.router.presentOpportunityProducts(opportunityID: opportunityID, products: []) { [weak self] in
            guard let self else { return }
            self.fetchClientOpprtunities()
            self.presentOpportunityDetailsScreen(opportunityID: opportunityID)
        }
    }
    
    func getOpportunities() {
        self.fetchClientOpprtunities()
    }
    
    func didTapFilter() {
        self.router.presentOpportunitiesFilterScreen(filterData: self.filterData) { [weak self] filterData in
            guard let self = self else { return }
            self.filterData = filterData
            self.filterOpportunities()
        }
    }
    
    func filterOpportunities() {
        guard let opportunities else { return }

        let filteredOpportunities = opportunities.filter { opportunity in
            guard let closeDate = opportunity.closeDate else { return true }
            
            if let hasProducts = self.filterData?.hasProducts?.title {
                if hasProducts == "All" {
                    return opportunity.hasProducts || !opportunity.hasProducts
                } else if hasProducts == "Yes" {
                    return opportunity.hasProducts
                } else{
                    return !opportunity.hasProducts
                }
            }
            
//            if let type = self.filterData?.type?.title,
//                let startDate = self.filterData?.startDate?.date,
//                let endDate = self.filterData?.endDate?.date,
//                let status = self.filterData?.status?.title,
//                let hasProducts = self.filterData?.hasProducts {
//
//                return (startDate...endDate).contains(closeDate) &&
//                    opportunity.type == type &&
//                    opportunity.tag == status &&
//                    opportunity.hasProducts == hasProducts
//
//            } else if let type = self.filterData?.type?.title,
//                      let startDate = self.filterData?.startDate?.date,
//                      let endDate = self.filterData?.endDate?.date {
//
//                return (startDate...endDate).contains(closeDate) &&
//                    opportunity.type == type
//
//            } else if let type = self.filterData?.type?.title,
//                      let status = self.filterData?.status?.title,
//                      let hasProducts = self.filterData?.hasProducts {
//
//                return opportunity.type == type &&
//                    opportunity.tag == status &&
//                    opportunity.hasProducts == hasProducts
//
//            } else if let type = self.filterData?.type?.title {
//                return opportunity.type == type
//            } else if let startDate = self.filterData?.startDate?.date {
//                return startDate <= closeDate
//            } else if let endDate = self.filterData?.endDate?.date {
//                return closeDate <= endDate
//            }
            return true
        }

        self.clientOpportunities = .found(filteredOpportunities)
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
    
    private func fetchClientOpprtunities() {
        self.clientOpportunities = .loading(self.clientOpportunities.value)
        self.task = Task { @MainActor in
            let stream = self.adapter.fetchClientOpportunities(for: self.clientId)
                .mapErrorToResult { .failure(ErrorDisplayable($0)) }
                .values
            for await result in stream {
                self.clientOpportunities = .fromResult(result: result)
                self.opportunities = self.clientOpportunities.value
                self.filterOpportunities()
            }
            self.task = nil
        }
    }
    
    deinit {
        self.task?.cancel()
    }
}
