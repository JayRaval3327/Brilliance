//  Copyright (c) 2020 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI
import MaisonKit

// MARK: - Create initial view controllers
extension SceneDelegate {

    func buildAppointmentsTab(factory: SceneFactory) -> UIViewController { // TODO: Replace with the notification tab
        let scene = factory.retrieveScene(with: AppointmentsRouteDescriptor())
        let controller = factory.createViewController(scene)
        return StylableNavigationController(rootViewController: controller)
    }

    func buildClientsTab(factory: SceneFactory) -> UIViewController {
        let scene = factory.retrieveScene(with: ClientListsRouteDescriptor())
        let controller = factory.createViewController(scene)
        return StylableNavigationController(rootViewController: controller)
    }
    
    func buildOpportunitiesTab(factory: SceneFactory) -> UIViewController {
        let scene = OpportunitiesScene(clientId: nil)
        let controller = factory.createViewController(scene)
        controller.tabBarItem = UITabBarItem(title: MKLocalizedString("tab.opportunities.title", comment: ""),
                                             image: controller.stylist.uiImage(for: "button-tabbar[disabled]_icon-opportunity"),
                                             selectedImage: controller.stylist.uiImage(for: "icon-opportunity"))
        return StylableNavigationController(rootViewController: controller)
    }

    func buildDashboardTab(factory: SceneFactory) -> UIViewController {
        let scene = factory.retrieveScene(with: DashboardRouteDescriptor())
        let controller = factory.createViewController(scene)
        let dashboardsController = StylableNavigationController(rootViewController: controller)
        if let stylist {
            self.dashboardManager = DashboardRefresher(controller: dashboardsController, stylist: stylist)
        }
        return dashboardsController
    }

    func buildSettingsTab(factory: SceneFactory) -> UIViewController {
        let scene = factory.retrieveScene(with: SettingsRouteDescriptor())
        let controller = factory.createViewController(scene)
        // To be removed. temporary code until we place notification center in the correct place.
        self.subscribeToNotificationCenterIfNecessary(controller: controller)
        return StylableNavigationController(rootViewController: controller)
    }

    func buildCatalogTab(factory: SceneFactory) -> UIViewController {
        let scene = factory.retrieveScene(with: ProductCatalogRouteDescriptor(category: nil))
        let controller = factory.createViewController(scene)
        return StylableNavigationController(rootViewController: controller)
    }

    // To be removed. temporary code until we place notification center in the correct place.
    private func subscribeToNotificationCenterIfNecessary(controller: UIViewController) {
        guard Features.manager.isEnabled(.notificationCenter, defaultValue: false) else {
            return
        }
        self.notificationCenterAdapter.getNotificationCenterItems().sink { completion in
            if case .failure = completion {
                controller.tabBarItem.badgeValue = nil
            }
        } receiveValue: { displayabe in
            let totalItems = displayabe.value?.sections
                .map { $0.items.filter { !$0.isRead }.count }
                .reduce(0, +) ?? 0
            controller.tabBarItem.badgeValue = totalItems == 0 ? nil : "\(totalItems)"
        }.store(in: &self.cancellables)
    }
}
