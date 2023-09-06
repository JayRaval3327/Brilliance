//  Copyright © 2023 LVMH. All rights reserved.

struct HomeScene: Scene {
    let searchRouteDescriptor: RouteDescriptor?

    init(searchRouteDescriptor: RouteDescriptor?) {
        self.searchRouteDescriptor = searchRouteDescriptor
    }

    func createViewController() -> HomeViewController {
        return HomeViewController()
    }

    func configure(controller: HomeViewController, using factory: SceneFactory) {
        let router = DefaultHomeRouter(controller: controller, factory: factory)
        let viewModel = HomeViewModel(router: router)
        controller.viewModel = viewModel
        self.addSearchControllerIfNeeded(controller: controller, factory: factory)
    }

    private func addSearchControllerIfNeeded(controller: HomeViewController, factory: SceneFactory) {
        guard let searchRouteDescriptor else { return }
        let scene = factory.retrieveScene(with: searchRouteDescriptor)
        if let clientSearchController = factory.createViewController(scene) as? UIViewController & UISearchResultsUpdating {
            let searchController = factory.createSearchController(searchResultsController: clientSearchController)
            searchController.searchResultsUpdater = clientSearchController
            controller.searchController = searchController
        }
    }
}
