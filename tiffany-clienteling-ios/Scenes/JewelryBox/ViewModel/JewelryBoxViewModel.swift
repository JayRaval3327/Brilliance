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
        let filters = ["All", "Necklaces", "Earrings", "Rings"].map { JewelryBoxDisplayable.Filter(id: $0, name: $0) }
        return .init(filters: filters)
    }
}

final class JewelryBoxViewModel: ObservableObject {
    
    @Inject private var purchasesAdapter: ClientPurchasesAdapter
    private(set) var purchases = ResultState<JewelryBoxDisplayable, ErrorDisplayable>.waiting
    @Published var selectedFilters: Set<JewelryBoxDisplayable.Filter> = []
    @Published private(set) var selectedSort: String?

    private let clientId: String
    private let router: any JewelryBoxRouter
    
    init(clientId: String, router: any JewelryBoxRouter) {
        self.clientId = clientId
        self.router = router
    }
    
    func fetchPurchases() async {
        do {
            try await Task.sleep(for: .seconds(1))
            self.purchases = .found(.preview)
        } catch {
            self.purchases = .failed(ErrorDisplayable(error))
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
