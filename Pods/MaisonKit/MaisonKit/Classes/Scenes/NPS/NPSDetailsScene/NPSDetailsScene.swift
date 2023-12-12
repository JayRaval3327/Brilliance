//  Copyright © 2022 LVMH. All rights reserved.

struct NPSDetailsScene: Scene {

    private let id: String
    private let shouldShowClient360: Bool

    init(id: String, shouldShowClient360: Bool = true) {
        self.id = id
        self.shouldShowClient360 = shouldShowClient360
    }

    func createViewController() -> NPSDetailsViewController {
        return NPSDetailsViewController()
    }

    func configure(controller: NPSDetailsViewController,
                   using factory: SceneFactory) {
        let router = DefaultNPSDetailsRouter(controller: controller, factory: factory)
        let viewModel = NPSDetailsViewModel(npsID: self.id, router: router, shouldShowClient360: self.shouldShowClient360)
        controller.viewModel = viewModel
    }
}
