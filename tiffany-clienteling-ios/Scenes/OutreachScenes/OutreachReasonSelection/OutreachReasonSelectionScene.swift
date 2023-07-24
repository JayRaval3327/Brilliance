// 
//  OutreachReasonSelectionScene.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-07-23.
//
import MaisonKit

struct OutreachReasonSelectionScene: Scene {

    let reasons: [OutreachReason]
    private let selectedReasonId: OutreachReason.ID?
    private let onSelectReason: (OutreachReason.ID) -> Void
    
    init(reasons: [OutreachReason],
         selectedReasonId: OutreachReason.ID?,
         onSelectReason: @escaping (OutreachReason.ID) -> Void) {
        self.reasons = reasons
        self.selectedReasonId = selectedReasonId
        self.onSelectReason = onSelectReason
    }

    func createViewController() -> OutreachReasonSelectionViewController {
        return OutreachReasonSelectionViewController()
    }

    func configure(controller: OutreachReasonSelectionViewController,
                   using factory: SceneFactory) {
        let router = DefaultOutreachReasonSelectionRouter(controller: controller, factory: factory)
        let viewModel = OutreachReasonSelectionViewModel(reasons: reasons,
                                                         router: router,
                                                         selectedReasonId: self.selectedReasonId,
                                                         onSelectReason: onSelectReason)
        controller.viewModel = viewModel
    }
}
