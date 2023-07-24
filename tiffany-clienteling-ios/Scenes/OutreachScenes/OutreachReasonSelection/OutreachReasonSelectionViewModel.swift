// 
//  OutreachReasonSelectionViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-07-23.
//

import Combine
import MaisonKit

final class OutreachReasonSelectionViewModel: ObservableObject {
    
    let reasons: [OutreachReason]
    private let router: OutreachReasonSelectionRouter
    
    @Published var selectedReasonId: OutreachReason.ID? {
        didSet {
            if let reasonId = self.selectedReasonId {
                self.onSelectReason(reasonId)
            }
        }
    }
    
    private let onSelectReason: (OutreachReason.ID) -> Void
    
    
    init(reasons: [OutreachReason],
         router: OutreachReasonSelectionRouter,
         selectedReasonId: OutreachReason.ID? = nil,
         onSelectReason: @escaping (OutreachReason.ID) -> Void) {
        self.reasons = reasons
        self.router = router
        self.selectedReasonId = selectedReasonId
        self.onSelectReason = onSelectReason
    }
}
