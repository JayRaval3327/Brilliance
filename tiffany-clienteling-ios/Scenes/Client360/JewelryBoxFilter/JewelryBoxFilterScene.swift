// 
//  JewelryBoxFilterScene.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-09-22.
//

import MaisonKit

struct JewelryBoxFilterScene: Scene {
    private let onDone: (_ startDate: Date?, _ endDate: Date?, UIViewController) -> Void
    private let onCancel: ((UIViewController) -> Void)?
    private var startDate: Date?
    private var endDate: Date?
    
    init(startDate: Date?,
         endDate: Date?,
         onDone: @escaping (_ startDate: Date?, _ endDate: Date?, UIViewController) -> Void,
         onCancel: ((UIViewController) -> Void)?) {
        self.startDate = startDate
        self.endDate = endDate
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
            self.onDone(nil, nil, controller)
        }
        
        let router = DefaultJewelryBoxFilterRouter(controller: controller, factory: factory)
        let viewModel = JewelryBoxFilterViewModel(router: router,
                                                  startDate: self.startDate,
                                                  endDate: self.endDate,
                                                  onCancel: onCancelAction) { [weak controller] startDate, endDate in
            guard let controller else { return }
            self.onDone(startDate, endDate, controller)
        }
        controller.viewModel = viewModel
    }
}
