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

    private let clientNumber: String
    private let router: any JewelryBoxRouter
    
    init(clientNumber: String, router: any JewelryBoxRouter) {
        self.clientNumber = clientNumber
        self.router = router
    }
    
    func fetchData() async {
        await withTaskGroup(of: Void.self) { group in
            group.addTask { await self.fetchStats() }
            group.addTask { await self.fetchPurchases() }
        }
    }
    
    @MainActor
    func fetchPurchases() async {
        do {
            self.purchases = .loading(.loadingStateOrders)
            let purchases = try await self.purchasesAdapter.getAllPurchasesForClient(filters: [], clientNumber: self.clientNumber)
            self.purchases = .found(purchases)
        } catch {
            self.purchases = .failed(ErrorDisplayable(error))
        }
    }
    
    @MainActor
    func fetchStats() async {
        do {
            self.stats = .loading(.loadingStateDisplayable)
            let breakdown = try await self.purchasesAdapter.getStatsForClient(clientNumber: self.clientNumber)
            self.stats = .found(breakdown)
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
