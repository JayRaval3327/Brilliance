// 
//  AddProductViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-13.
//

import Combine

final class AddProductViewModel: ObservableObject {

    private var opportunityId : String
    private let router: AddProductRouter
    private let onCancel: () -> Void
    
    init(opportunityId : String,
         router: AddProductRouter,
         onCancel: @escaping () -> Void) {
        self.opportunityId = opportunityId
        self.router = router
        self.onCancel = onCancel
    }
    
    func didTapScanProduct() {
        self.router.presentScanBarcode { [router] reference in
//            router.presentProductDetails(context: .product(productId: reference, masterId: nil))
        }
    }
    
    func didTapClose() {
        self.onCancel()
    }
}
