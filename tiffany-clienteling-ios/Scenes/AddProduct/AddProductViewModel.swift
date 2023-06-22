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
    private let onDone: (EditResult) -> Void
    
    enum EditResult {
        case save(success: Bool)
    }
    
    init(opportunityId : String,
         router: AddProductRouter,
         onCancel: @escaping () -> Void,
         onDone: @escaping (_ result: EditResult) -> Void = { _ in }) {
        self.opportunityId = opportunityId
        self.router = router
        self.onCancel = onCancel
        self.onDone = onDone
    }
    
    func didTapScanProduct() {
        self.router.presentScanBarcode { [router] reference in
            //            router.presentProductDetails(context: .product(productId: reference, masterId: nil))
        }
    }
    
    func didTapClose() {
        self.onCancel()
    }
    
    func didTapSave(){
        self.onDone(.save(success: true))
    }
}
