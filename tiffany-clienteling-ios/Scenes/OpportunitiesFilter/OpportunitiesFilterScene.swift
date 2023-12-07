// 
//  OpportunitiesFilterScene.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-12-06.
//

import MaisonKit

struct OpportunitiesFilterScene: Scene {
    
    let filterData: OpportunitiesFilterData?
    let onDone: (OpportunitiesFilterData?, UIViewController) -> Void
    let cancel: ((UIViewController) -> Void)?
    
    init(filterData: OpportunitiesFilterData?, onDone: @escaping (OpportunitiesFilterData?, UIViewController) -> Void, cancel: ((UIViewController) -> Void)?) {
        self.filterData = filterData
        self.onDone = onDone
        self.cancel = cancel
    }

    func createViewController() -> OpportunitiesFilterViewController {
        return OpportunitiesFilterViewController()
    }

    func configure(controller: OpportunitiesFilterViewController,
                   using factory: SceneFactory) {
        
        let onCancelAction = { [weak controller] in
            guard let controller else { return }
            self.onDone(nil, controller)
        }
        
        let onDoneAction = { [weak controller] filterData in
            guard let controller else { return }
            self.onDone(filterData, controller)
        }
        
        let router = DefaultOpportunitiesFilterRouter(controller: controller, factory: factory)
        let viewModel = OpportunitiesFilterViewModel(router: router, filterData: filterData, onDone: onDoneAction, onCancel: onCancelAction)
        controller.viewModel = viewModel
    }
}
