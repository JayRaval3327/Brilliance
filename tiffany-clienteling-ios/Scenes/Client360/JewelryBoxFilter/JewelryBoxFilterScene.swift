//
//  JewelryBoxFilterScene.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-09-22.
//

import MaisonKit

struct JewelryBoxFilterScene: Scene {
    private let onDone: (_ filterData: JewelryBoxFilterData?, UIViewController) -> Void
    private let onCancel: ((UIViewController) -> Void)?
    private var filterData: JewelryBoxFilterData?
    
    init(filterData: JewelryBoxFilterData?,
         onDone: @escaping (_ filterData: JewelryBoxFilterData?, UIViewController) -> Void,
         onCancel: ((UIViewController) -> Void)?) {
        self.filterData = filterData
        self.onDone = onDone
        self.onCancel = onCancel
    }
    
    func createViewController() -> JewelryBoxFilterViewController {
        return JewelryBoxFilterViewController()
    }
    
    func configure(controller: JewelryBoxFilterViewController,
                   using factory: SceneFactory) {
        
        let onCancelAction = { [weak controller] in
            guard let controller else { return }
            self.onDone(nil, controller)
        }
        
        let router = DefaultJewelryBoxFilterRouter(controller: controller, factory: factory)
        let viewModel = JewelryBoxFilterViewModel(router: router,
                                                  filterData: self.filterData,
                                                  onCancel: onCancelAction) { [weak controller] filterData in
            guard let controller else { return }
            self.onDone(filterData, controller)
        }
        controller.viewModel = viewModel
    }
}
