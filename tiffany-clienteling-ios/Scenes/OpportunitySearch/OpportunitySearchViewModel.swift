// 
//  OpportunitySearchViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 28/11/2023.
//

import Combine
import MaisonKit
import Biodag

final class OpportunitySearchViewModel: ObservableObject {
    private typealias PipelinePublisher = AnyPublisher<ResultState<[OpportunityDisplayable], ErrorDisplayable>, Never>
    private typealias PipelineResult = (result: ResultState<[OpportunityDisplayable], ErrorDisplayable>, text: String)
    @Published var searchText: String = ""
    @Published private(set) var opportunities: ResultState<[OpportunityDisplayable], ErrorDisplayable> = .waiting
    @Inject private var adapter: OpportunitiesAdapter
    private let router: OpportunitySearchRouter

    init(router: OpportunitySearchRouter) {
        self.router = router
    }
    
    func listenToSearchText() {
        self.$searchText
            .dropFirst() // We don't care about the initial value
            .removeDuplicates()  // We don't want to search duplicate values
            .debounce(for: .milliseconds(250), scheduler: DispatchQueue.main) // If user is still typing don't search yet
            .handleEvents(receiveOutput: { [weak self] _ in // Start loading
                self?.opportunities = .loading(self?.opportunities.value)
            })
            .map { [weak self] searchText -> AnyPublisher<ResultState<[OpportunityDisplayable], ErrorDisplayable>, Never> in
                guard let self else {
                    return Just(.waiting).eraseToAnyPublisher()
                }
                return self.buildNetworkRequestIfNecessary(text: searchText)
            }
            .switchToLatest()
            .assign(to: &self.$opportunities)
    }
    
    func didTapOpportunity(_ id: OpportunityDisplayable.ID) {
        self.router.presentOpportunityDetails(opportunityID: id)
    }
    
    private func buildNetworkRequestIfNecessary(text: String) -> PipelinePublisher {
        // Decide if we want to make a request or not
        if text.isEmpty {
            return Just(.waiting).eraseToAnyPublisher()
        } else {
            return self.adapter.searchOpportunities(searchText: text)
                .map { [weak self] result -> PipelineResult in
                    guard let self else { return (.waiting, text) }
                    return (.fromResult(result: result), text)
                }
                .mapErrorToResult { (.failed(ErrorDisplayable($0)), text) }
                .handleEvents(receiveOutput: { [weak self] _, text in
                    self?.handleSearchEvent(withText: text)
                })
                .map(\.result)
                .eraseToAnyPublisher()
        }
    }
    
    private func handleSearchEvent(withText query: String) {
        Analytics.log(SearchPerformedEvent(source: .opportunities, query: query))
    }
}
