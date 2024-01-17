//  Copyright © 2024 LVMH. All rights reserved.

/// A structure representing a landing page scene in the application.
public struct LandingPageScene: Scene {
    /// The route descriptor for searching within the landing page.
    let searchRouteDescriptor: RouteDescriptor?
    /// A unique identifier associated with the landing page scene.
    let identifier: String?
    /// The stylist section associated with the landing page scene.
    let stylistSection: String?
    /// The image icon for the landing page scene in the app's tab bar.
    let tabBarImageIcon: String?
    /// The title for the landing page scene in the app's tab bar.
    let tabBarTitle: String?

    /// Initializes a new instance of LandingPageScene.
    ///
    /// - Parameters:
    ///   - searchRouteDescriptor: An optional route descriptor for enabling search functionality.
    ///   - identifier: A unique identifier for the landing page scene.
    ///   - stylistSection: The stylist section associated with the landing page scene.
    ///   - tabBarImageIcon: The image icon to be displayed in the app's tab bar.
    ///   - tabBarTitle: The title to be displayed in the app's tab bar for the landing page scene.
    public init(searchRouteDescriptor: RouteDescriptor?,
                identifier: String?,
                stylistSection: String? = nil,
                tabBarImageIcon: String? = nil,
                tabBarTitle: String? = nil) {
        self.searchRouteDescriptor = searchRouteDescriptor
        self.identifier = identifier
        self.stylistSection = stylistSection
        self.tabBarImageIcon = tabBarImageIcon
        self.tabBarTitle = tabBarTitle
    }

    /// Creates and returns a view controller instance for the landing page.
    ///
    /// - Returns: A LandingPageViewController instance.
    public func createViewController() -> LandingPageViewController {
        return LandingPageViewController(styleName: self.stylistSection, tabTitle: self.tabBarTitle, tabIcon: self.tabBarImageIcon)
    }

    /// Configures the provided LandingPageViewController using the given SceneFactory.
    ///
    /// - Parameters:
    ///   - controller: The LandingPageViewController to be configured.
    ///   - factory: The SceneFactory used for configuration.
    public func configure(controller: LandingPageViewController,
                          using factory: SceneFactory) {
        let router = DefaultLandingPageRouter(controller: controller, factory: factory)
        let viewModel = LandingPageViewModel(router: router,
                                             identifier: self.identifier )
        controller.viewModel = viewModel
        self.addSearchControllerIfNeeded(controller: controller, factory: factory)
    }

    /// Private method to add a search controller to the LandingPageViewController if needed.
    ///
    /// - Parameters:
    ///   - controller: The LandingPageViewController to which the search controller will be added.
    ///   - factory: The SceneFactory used to retrieve and create scenes.
    private func addSearchControllerIfNeeded(controller: LandingPageViewController, factory: SceneFactory) {
        guard let searchRouteDescriptor else { return }
        let scene = factory.retrieveScene(with: searchRouteDescriptor)
        if let clientSearchController = factory.createViewController(scene) as? UIViewController & UISearchResultsUpdating {
            let searchController = factory.createSearchController(searchResultsController: clientSearchController)
            searchController.searchResultsUpdater = clientSearchController
            controller.searchController = searchController
        }
    }
}
