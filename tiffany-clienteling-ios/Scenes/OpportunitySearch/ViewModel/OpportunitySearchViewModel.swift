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
    static let alertConfirmationClearButtonTitle = LocalizedString("opportunities.search.recently-searched.alert.clear-confirmation.button.title",
                                                                     comment: "Title for button when clearing recent opportunity searches")
    static let alertConfirmationClearTitle = LocalizedString("opportunities.search.recently-searched.alert.clear-confirmation.title",
                                                               comment: "The title for the alert when clearing recent opportunity searches")
    static let alertConfirmationClearMessage = LocalizedString("opportunities.search.recently-searched.alert.clear-confirmation.message",
                                                                 comment: "Message for the alert when clearing recent opportunity searches")
    static let minimumNumberOfCharactersText = LocalizedString("client-search.required-query-length.error.title",
                                                                 comment: "Error message when text searched doesn't have required length")
    static let emptyTitle = LocalizedString("opportunities.search.empty.title",
                                              comment: "Empty view title when there are no opportunities")
    static let emptySubtitle = LocalizedString("opportunities.search.empty.subtitle",
                                                 comment: "Empty view subtitle when there are no opportunities")

}

final class OpportunitySearchViewModel: ObservableObject {
    private typealias PipelinePublisher = AnyPublisher<ResultState<[OpportunityDisplayable], ErrorDisplayable>, Never>
    private typealias PipelineResult = (result: ResultState<[OpportunityDisplayable], ErrorDisplayable>, text: String)

    private static let logger = Logger(
        subsystem: Bundle.main.bundleIdentifier!,
        category: String(describing: OpportunitySearchViewModel.self)
    )
    
    @Published private(set) var opportunities: ResultState<[OpportunityDisplayable], ErrorDisplayable> = .waiting
    @Published private(set) var noticeText: String?
    @Published var searchText: String = ""
    @Published var alertContext: AlertContext?
    @Inject private var adapter: OpportunitiesAdapter
    
    private let router: OpportunitySearchRouter
    private let recentSearchPerformer: RecentSearchesPerformer<Opportunity>
    
    private enum Constants {
        static let minimumNumberOfCharacters = 2
    }
    
    init(router: OpportunitySearchRouter) {
        self.router = router
        self.recentSearchPerformer = RecentSearchesPerformer(provider: .shared, logger: Self.logger)
    }

    func listenToSearchText() {
        self.$searchText
            .dropFirst() // We don't care about the initial value
            .removeDuplicates()  // We don't want to search duplicate values
            .handleEvents(receiveOutput: { [weak self] in
                self?.setNoticeMessageIfNecessary(text: $0)
            })
            .debounce(for: .milliseconds(500), scheduler: DispatchQueue.main) // If user is still typing don't search yet
            .handleEvents(receiveOutput: { [weak self] _ in // Start loading
                self?.opportunities = .loading(nil)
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

    private func setNoticeMessageIfNecessary(text: String) {
        guard text.isEmpty || text.count >= Constants.minimumNumberOfCharacters else {
            self.noticeText = String(format: Labels.minimumNumberOfCharactersText, Constants.minimumNumberOfCharacters)
            return
        }
        self.noticeText = nil
    }

    func didTapOpportunity(_ id: OpportunityDisplayable.ID) {
        self.saveToRecentSearches(id: id)
        self.router.presentOpportunityDetails(opportunityID: id)
    }
    
    func didSelectContextMenuItem(action: ActionType) {
        self.handleActionType(action: action)
    }

    private func saveToRecentSearches(id: String) {
        let opportunity = self.getOpportunity(from: id)
        self.recentSearchPerformer.addToRecentSearches(id: id) { context in
            guard let opportunity else { throw ErrorDisplayable.dataError }
            let cacheItem = Opportunity(context: context)
            cacheItem.populate(from: opportunity)
        }
    }
    
    private func getOpportunity(from id: String) -> OpportunityDisplayable? {
        guard let opportunities = self.opportunities.value,
              let opportunity = opportunities.first(where: { $0.id == id }) else {
            return nil
        }
        return opportunity
    }
    
    private func clearRecentSearches() {
        do {
            try self.recentSearchPerformer.resetRecentSearches()
        } catch {
            Self.logger.error("Could not clear recent searches \(error.localizedDescription)")
        }
    }
    
    private func buildNetworkRequestIfNecessary(text: String) -> PipelinePublisher {
        // Decide if we want to make a request or not   
        let text = text.trimmingCharacters(in: .whitespacesAndNewlines)
            .components(separatedBy: .salesforceReservedCharacers)
            .joined()
        if text.count < Constants.minimumNumberOfCharacters {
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

    func getEmptyDataViewModel() -> AuxiliaryViewModel {
        return AuxiliaryViewModel.emptyDataModel(
            title: Labels.emptyTitle,
            subtitle: Labels.emptySubtitle
        )
    }
}

extension OpportunitySearchViewModel: ActionHandlerViewModel {
    var actionHandlingRouter: ActionScenePresenterRouter { return self.router }
}

extension CharacterSet {
    static let salesforceReservedCharacers = CharacterSet(
        charactersIn: #"? & | ! { } [ ] ( ) ^ ~ * : \ " ' + -"#
    )
}
