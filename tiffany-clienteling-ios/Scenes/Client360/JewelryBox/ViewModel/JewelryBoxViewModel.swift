// 
//  JewelryBoxViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 04/05/2023.
//

import Combine
import MaisonKit
import Biodag

extension JewelryBoxDisplayable {
    static var preview: Self {
        return JewelryBoxDisplayable(orders: [])
    }
}

final class JewelryBoxViewModel: ObservableObject {
    
    @Inject private var purchasesAdapter: ClientPurchasesAdapter
    @Published private(set) var purchases = ResultState<JewelryBoxDisplayable, ErrorDisplayable>.waiting
    @Published private(set) var stats = ResultState<SpendingBreakdownDisplayable, ErrorDisplayable>.waiting
    @Published var selectedFilters: Set<JewelryBoxDisplayable.Filter> = []
    @Published private(set) var selectedSort: String?

    private let clientID: String
    private let router: any JewelryBoxRouter
    
    init(clientID: String, router: any JewelryBoxRouter) {
        self.clientID = clientID
        self.router = router
    }
    
    func fetchData() async {
        await withThrowingTaskGroup(of: Void.self) { group in
            group.addTask {
                try Task.checkCancellation()
                await self.fetchStats()
                
            }
            group.addTask {
                try Task.checkCancellation()
                await self.fetchPurchases()
            }
        }
    }
    
    @MainActor
    func fetchPurchases() async {
        do {
            self.purchases = .loading(.loadingStateOrders)
            let purchases = try await self.purchasesAdapter.getAllPurchasesForClient(filters: [], clientID: self.clientID)
            self.purchases = .found(purchases)
        } catch {
            self.purchases = .failed(ErrorDisplayable(error))
        }
    }
    
    @MainActor
    func fetchStats() async {
        do {
            self.stats = .loading(.loadingStateDisplayable)
            let results = self.purchasesAdapter.getStatsForClient(clientID: self.clientID).values
            for try await result in results {
                self.stats = .fromResult(result: result)
            }
        } catch {
            self.stats = .failed(ErrorDisplayable(error))
        }
    }
    
    func openSortScreen() {
        self.router.presentPurchaseSort(
            sortItems: (0...5).map { SortItem(id: "\($0)", title: "\($0)" ) },
            selectedSortValue: self.selectedSort) { [weak self] in
                self?.selectedSort = $0
            }
    }
    
    func didTapFilter(_ filter: JewelryBoxDisplayable.Filter) {
        if self.selectedFilters.contains(filter) {
            self.selectedFilters.remove(filter)
        } else {
            self.selectedFilters.insert(filter)
        }
    }
}
