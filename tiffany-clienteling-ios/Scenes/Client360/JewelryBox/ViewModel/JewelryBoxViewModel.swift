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
    private var originalPurchaseData: [JewelryBoxOrderDisplayable]?
    @Published private(set) var purchases = ResultState<[JewelryBoxOrderDisplayable], ErrorDisplayable>.waiting
    @Published private(set) var stats = ResultState<SpendingBreakdownDisplayable, ErrorDisplayable>.waiting
    @Published private(set) var selectedSort: String?
    
    private let clientID: String
    private let router: any JewelryBoxRouter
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
            let purchases = try await self.purchasesAdapter.getAllPurchasesForClient(clientID: self.clientID)
            self.originalPurchaseData = purchases
            self.filterJewelry()
        } catch {
            self.purchases = .failed(ErrorDisplayable(error))
        }
    }
    
    func logViewAnalytics() {
        Analytics.log(JewelryBoxViewedEvent())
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
    
    func logViewAnalytics() {
        Analytics.log(JewelryBoxViewedEvent())
    }
    
    func fetchAllData() {
        self.fetchTask = Task {
            await self.fetchData()
            self.fetchTask = nil
        }
    }

    func openFilterScreen() {
        self.router.presentJewelryFilter(filterData: self.filterData) { filterData in
            self.filterData = filterData
            self.filterJewelry()
        }
    }
    
    func filterJewelry() {
        guard let originalPurchaseData else { return }
        let filteredOrders = originalPurchaseData.filter { order in
            guard let orderDate = order.date else { return true }
            if let startDate = self.filterData?.startDate?.date, let endDate = self.filterData?.endDate?.date {
                return (startDate...endDate).contains(orderDate)
            } else if let startDate = self.filterData?.startDate?.date {
                return startDate <= orderDate
            } else if let endDate = self.filterData?.endDate?.date {
                return orderDate <= endDate
            }
            return true
        }
        self.purchases = .found(filteredOrders)
    }

    var showFiltersButton: Bool {
        self.originalPurchaseData?.isEmpty == false
    }

    func onDisappear() {
        self.fetchTask?.cancel()
    }
    
    func didTapOrder(order: JewelryBoxOrderDisplayable) {
        self.router.presentOrderDetails(orderID: order.id)
    }
    
    var selectedFiltersBadge: String? {
        return self.filterData?.filterBadge
    }
}
