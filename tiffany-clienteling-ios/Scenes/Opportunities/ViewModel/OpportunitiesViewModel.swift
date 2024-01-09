// 
//  OpportunitiesViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 01/06/2023.
//

import Combine
import Biodag
import MaisonKit
import SwiftUI

@MainActor
final class OpportunitiesViewModel: ObservableObject {
    
    @Published private(set) var opportunities: ResultState<[OpportunityDisplayable], ErrorDisplayable> = .waiting
    @Published private(set) var filterData: DynamicFormDisplayable?

    private let router: OpportunitiesRouter
    private let clientId: String?
    private var selectedSort: String?
    private var sortItems: [SortItem] = []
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
        self.router.presentCreateNewOpportunityScreen(clientId: clientId) { [weak self] opportunityID in
            guard let self = self else { return }
            if let opportunityID {
                self.fetchOpportunities()
                self.presentOpportunityDetailsScreen(opportunityID: opportunityID)
            }
        }
    }
    
    func presentOpportunityProducts(opportunityID: String) {
        self.router.presentOpportunityProducts(opportunityID: opportunityID, products: []) { [weak self] in
            guard let self else { return }
            self.fetchOpportunities()
            self.presentOpportunityDetailsScreen(opportunityID: opportunityID)
        }
    }
    
    func getOpportunities() {
        self.fetchOpportunities(firstLoad: true)
    }
    
    func didTapFilter() {
        guard let filterData else { return }
        self.router.presentFiltersForm(form: filterData, resultCount: opportunities.value?.count ?? 0 ) { [weak self] selectedFilters in
            self?.filterData = DynamicFormDisplayable(page: filterData.page,
                                                      rules: filterData.rules,
                                                      data: selectedFilters ?? filterData.data)
            self?.fetchOpportunities()
        }
    }
    
    func didTapSort() {
        self.router.presentOpportunitiesSort(sortItems: self.sortItems, initialSortValue: self.selectedSort) { [weak self] criteria in
            self?.selectedSort = criteria
            self?.fetchOpportunities()
        }
    }
    
    var selectedFiltersBadge: String? {
        return self.filterData?.filterButtonBadge
    }
    
    func didTapOpportunity(opportunityID: String) {
        self.presentOpportunityDetailsScreen(opportunityID: opportunityID)
    }
    
    func presentOpportunityDetailsScreen(opportunityID: String) {
        self.router.presentOpportunityDetailsScreen(clientId: clientId, opportunityId: opportunityID) { [weak self] didDelete in
            if didDelete {
                self?.getOpportunities()
                ToastView.show(text: Labels.deleteSuccessText, style: .success)
            }
        }
    }
    
    func didSelectContextMenuItem(action: ActionType) {
        self.handleActionType(action: action)
    }
    
    private func fetchOpportunities(firstLoad: Bool = false) {
        let stream = self.adapter.getOpportunities(selectedFilters: self.filterData?.data,
                                                   selectedSort: self.selectedSort)
//            .handleEvents(receiveSubscription: { [weak self] _ in
//                self?.setLoading()
//            })
            .mapErrorToResult { .failure(ErrorDisplayable($0)) }
            .values
        if firstLoad {
            self.setLoading()
        }
        self.task?.cancel()
        self.task = nil
        self.task = Task { [weak self] in
            for await result in stream {
                self?.updateOpportunities(from: result)
            }
        }
    }

    private func setLoading() {
        withAnimation {
            self.opportunities = .loading(self.opportunities.value)
        }
    }

    @MainActor
    private func updateOpportunities(from result: Result<OpportunitiesDisplayable, ErrorDisplayable>) {
        withAnimation {
            self.opportunities = .fromResult(result: result.map(\.opportunities))
            self.filterData = result.value?.filterForm
        }
        self.sortItems = result.value?.sortItems ?? []
        self.selectedSort = result.value?.selectedSortValue
    }
    
    deinit {
        self.task?.cancel()
    }
}

private extension DynamicFormDisplayable {
    var filterButtonBadge: String? {
        let filters = ResourceFieldChange.createChanges(from: self.data.data, removeIfEmpty: true)
        return filters.isEmpty ? nil : "\(filters.count)"
    }
}

extension OpportunitiesViewModel: ActionHandlerViewModel {
    var actionHandlingRouter: ActionScenePresenterRouter { return self.router }
}
