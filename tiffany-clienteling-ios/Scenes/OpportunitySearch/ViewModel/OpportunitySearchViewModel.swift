// 
//  OpportunitySearchViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 28/11/2023.
//

import Combine
import MaisonKit
import Biodag
import os
import SwiftUI

private enum Labels {
    static let alertConfirmationClearButtonTitle = MKLocalizedString("catalog.search.recently-searched.alert.clear-confirmation.button.title",
                                                                     comment: "Title for button when clearing recent products searches")
    static let alertConfirmationClearTitle = MKLocalizedString("catalog.search.recently-searched.alert.clear-confirmation.title",
                                                               comment: "The title for the alert when clearing recent products searches")
    static let alertConfirmationClearMessage = MKLocalizedString("catalog.search.recently-searched.alert.clear-confirmation.message",
                                                                 comment: "Message for the alert when clearing recent products searches")
}

final class OpportunitySearchViewModel: ObservableObject {
    private typealias PipelinePublisher = AnyPublisher<ResultState<[OpportunityDisplayable], ErrorDisplayable>, Never>
    private typealias PipelineResult = (result: ResultState<[OpportunityDisplayable], ErrorDisplayable>, text: String)

    private static let logger = Logger(
        subsystem: Bundle.main.bundleIdentifier!,
        category: String(describing: OpportunitySearchViewModel.self)
    )
    
    @Published var searchText: String = ""
    @Published private(set) var opportunities: ResultState<[OpportunityDisplayable], ErrorDisplayable> = .waiting
    @Published var alertContext: AlertContext?
    @Inject private var adapter: OpportunitiesAdapter
    
    private let router: OpportunitySearchRouter
    private let recentSearchPerformer: RecentSearchesPerformer<Opportunity>
    
    init(router: OpportunitySearchRouter) {
        self.router = router
        self.recentSearchPerformer = RecentSearchesPerformer(provider: .shared, logger: Self.logger)
    }

    func listenToSearchText() {
        self.$searchText
            .dropFirst() // We don't care about the initial value
            .removeDuplicates()  // We don't want to search duplicate values
            .debounce(for: .milliseconds(250), scheduler: DispatchQueue.main) // If user is still typing don't search yet
            .handleEvents(receiveOutput: { [weak self] _ in // Start loading
                self?.opportunities = .loading(self?.opportunities.value)
            })
            .map { [weak self] searchText -> PipelinePublisher in
                guard let self else {
                    return Just(.waiting).eraseToAnyPublisher()
                }
                return self.buildNetworkRequestIfNecessary(text: searchText)
            }
            .switchToLatest()
            .assign(to: &self.$opportunities)

    }
    
    func didTapOpportunity(_ id: OpportunityDisplayable.ID) {
        self.router.presentOpportunityDetails(opportunityID: id, didDeleteOpportunity: { [weak self] in
            self?.removeFromRecentSearches(id: id)
        })
        self.saveToRecentSearches(id: id)
    }
    
    private func removeFromRecentSearches(id: String) {
        do {
            try self.recentSearchPerformer.deleteItem(id: id)
        } catch {
            Self.logger.error("Could not delete item \(error.localizedDescription)")
        }
    }

    private func saveToRecentSearches(id: String) {
        guard let opportunities = self.opportunities.value,
              let opportunity = opportunities.first(where: { $0.id == id }) else {
            return
        }
        self.recentSearchPerformer.addToRecentSearches(id: id) { context in
            let cacheItem = Opportunity(context: context)
            cacheItem.populate(from: opportunity)
        }
    }
    
    private func clearRecentSearches() {
        do {
            try self.recentSearchPerformer.resetRecentSearches()
        } catch {
            Self.logger.error("Could not clear recent searches \(error.localizedDescription)")
            ToastView.show(text: "Could not clear recent searches", style: .error)
        }
    }
    
    private func buildNetworkRequestIfNecessary(text: String) -> PipelinePublisher {
        // Decide if we want to make a request or not
        if text.isEmpty {
            return Just(.waiting).eraseToAnyPublisher()
        } else {
            return self.adapter.searchOpportunities(searchText: text)
                .mapErrorToResult { .failure(ErrorDisplayable($0)) }
                .map { result -> PipelineResult in
                    return (.fromResult(result: result), text)
                }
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

    func resetRecentSearchesAlert() {
        let secondaryButton = AlertContext.Button(title: Labels.alertConfirmationClearButtonTitle,
                                                  style: .destructive(action: self.clearRecentSearches))
        self.alertContext = AlertContext(title: Labels.alertConfirmationClearTitle,
                                         message: Labels.alertConfirmationClearMessage,
                                         secondaryButton: secondaryButton)
    }
}
