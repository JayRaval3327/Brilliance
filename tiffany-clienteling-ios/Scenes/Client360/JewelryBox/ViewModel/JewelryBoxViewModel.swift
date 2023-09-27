// 
//  JewelryBoxViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 04/05/2023.
//

import Combine
import MaisonKit
import Biodag

final class JewelryBoxViewModel: ObservableObject {
    
    @Inject private var purchasesAdapter: JewelryBoxAdapter
    private let originalPurchaseData = CurrentValueSubject<JewelryBoxDisplayable?, Never>(nil)
    @Published private(set) var purchases = ResultState<JewelryBoxDisplayable, ErrorDisplayable>.waiting
    @Published private(set) var stats = ResultState<SpendingBreakdownDisplayable, ErrorDisplayable>.waiting
    @Published var selectedFilters: Set<JewelryBoxDisplayable.Filter> = []
    @Published private(set) var selectedSort: String?
    
    private let clientID: String
    private let router: any JewelryBoxRouter
    
    private var startDate: Date?
    private var endDate: Date?
    private var filterData: JewelryBoxFilterData?
    
    private var fetchTask: Task<Void, Never>?
    
    init(clientID: String, router: any JewelryBoxRouter) {
        self.clientID = clientID
        self.router = router
    }
    
    func fetchData() async {
        self.fetchTask = Task {
            await withThrowingTaskGroup(of: Void.self) { group in
                group.addTask {
                    try Task.checkCancellation()
                    try await self.fetchStats()
                }
                group.addTask {
                    try Task.checkCancellation()
                    await self.fetchPurchases()
                }
            }
        }
        await fetchTask?.value
    }
    
    @MainActor
    func fetchPurchases() async {
        do {
            self.purchases = .loading(.loadingStateOrders)
            let purchases = try await self.purchasesAdapter.getAllPurchasesForClient(filters: [],
                                                                                     sort: self.selectedSort.map { .init(id: $0, title: "") },
                                                                                     clientID: self.clientID)
            
            self.originalPurchaseData.send(purchases)
            self.filterJewelry()
            //            self.purchases = .found(purchases)
        } catch {
            self.purchases = .failed(ErrorDisplayable(error))
        }
    }
    
    @MainActor
    func fetchStats() async throws {
        do {
            self.stats = .loading(.loadingStateDisplayable)
            self.stats = try await .found(self.purchasesAdapter.getStatsForClient(clientID: self.clientID))
        } catch {
            self.stats = .failed(ErrorDisplayable(error))
        }
    }
    
    func fetchAllData() {
        self.fetchTask = Task {
            await self.fetchData()
            self.fetchTask = nil
        }
    }
    
    func openSortScreen() {
        self.router.presentPurchaseSort(
            sortItems: self.purchases.value?.sortItems ?? [],
            selectedSortValue: self.selectedSort) { [weak self] in
                self?.selectedSort = $0
                self?.fetchAllData()
            }
    }
    
    func openFilterScreen() {
        self.router.presentJewelryFilter(startDate: self.startDate, endDate: self.endDate) { startDate, endDate in
            self.startDate = startDate
            self.endDate = endDate
            self.filterJewelry()
        }
    }
    
    func filterJewelry() {
        guard let purchasesData = originalPurchaseData.value else { return }
        let filteredOrders = purchasesData.orders.filter { order in
            if let orderDate = order.date?.value {
                if let startDate, let endDate {
                    return (startDate...endDate).contains(orderDate)
                } else if let startDate {
                    return startDate <= orderDate
                } else if let endDate {
                    return orderDate <= endDate
                }
                return true
            }
            return false
        }
        self.purchases = .found(JewelryBoxDisplayable(orders: filteredOrders, sortItems: purchasesData.sortItems))
    }
    
    var isSortEnabled: Bool {
        //        guard let purchases = self.purchases.value else { return false }
        //        return !purchases.sortItems.isEmpty
        false
    }
    
    func didTapFilter(_ filter: JewelryBoxDisplayable.Filter) {
        if self.selectedFilters.contains(filter) {
            self.selectedFilters.remove(filter)
        } else {
            self.selectedFilters.insert(filter)
        }
    }
    
    func onDisappear() {
        self.fetchTask?.cancel()
    }
    
    func didTapOrder(order: JewelryBoxDisplayable.Order) {
        self.router.presentOrderDetails(orderID: order.id)
    }
    
    deinit {
        //        self.fetchTask?.cancel()
        print("VM DEINIT")
    }
}
