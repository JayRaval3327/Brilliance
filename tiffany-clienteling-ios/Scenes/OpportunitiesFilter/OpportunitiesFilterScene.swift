// 
//  OpportunitiesFilterScene.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-12-06.
//

import MaisonKit

struct OpportunitiesFilterScene: Scene {
    private let filterData: DynamicFormDisplayable
    private let resultCount: Int?
    private let onDone: (AnyFormData?, UIViewController) -> Void
    private let onCancel: ((UIViewController) -> Void)
    
    init(filterData: DynamicFormDisplayable,
         resultCount: Int?,
         onDone: @escaping (AnyFormData?, UIViewController) -> Void,
         onCancel: @escaping ((UIViewController) -> Void)) {
        self.filterData = filterData
        self.resultCount = resultCount
        self.onDone = onDone
        self.onCancel = onCancel
    }
    func createViewController() -> OpportunitiesFilterViewController {
        return OpportunitiesFilterViewController()
    }

    func configure(controller: OpportunitiesFilterViewController,
                   using factory: SceneFactory) {
        
        let onCancelAction = { [weak controller] in
            guard let controller else { return }
            self.onCancel(controller)
        }
        
        let onDoneAction = { [weak controller] filterData in
            guard let controller else { return }
            self.onDone(filterData, controller)
        }
        
        let router = DefaultOpportunitiesFilterRouter(controller: controller, factory: factory)
        let viewModel = OpportunitiesFilterViewModel(router: router,
                                                     filterForm: filterData,
                                                     resultCount: resultCount ?? 0,
                                                     onDone: onDoneAction,
                                                     onCancel: onCancelAction)
        controller.viewModel = viewModel
    }
}
