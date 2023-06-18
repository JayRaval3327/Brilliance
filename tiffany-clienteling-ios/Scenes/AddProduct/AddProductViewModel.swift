// 
//  AddProductViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-13.
//

import Combine

final class AddProductViewModel: ObservableObject {

    private let router: AddProductRouter

    init(router: AddProductRouter) {
        self.router = router
    }
    
    func didTapScanProduct() {
        self.router.presentScanBarcode { [router] reference in
//            router.presentProductDetails(context: .product(productId: reference, masterId: nil))
        }
    }
}
