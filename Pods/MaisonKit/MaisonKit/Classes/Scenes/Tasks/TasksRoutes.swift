//  Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// This class is automatically invoked when a user calls `MaisonKit.initialize()`
@objc private final class TasksRoutes: NSObject, RouteRegistering {
    /// Registers all tasks routes.
    /// - Parameter registry: a `SceneRegistry` to register the routes onto.
    static func registerRoutes(onto registry: SceneRegistry) {

        registry.registerScene { (_: TasksRouteDescriptor) in
            return TasksScene()
        }

        registry.registerScene { (descriptor: TaskDetailsRouteDescriptor) in
            return TaskDetailsScene(taskID: descriptor.taskID)
        }

        registry.registerScene { (descriptor: TasksFiltersRouteDescriptor) in
            return FiltersScene(selectedFilters: descriptor.selectedFilters,
                                filters: descriptor.filters,
                                title: descriptor.title,
                                onDismiss: descriptor.onDismiss,
                                doneButtonTitle: descriptor.doneButtonTitle,
                                shouldShowToolbar: descriptor.shouldShowToolbar,
                                stylistHostingPath: "tasks",
                                onDone: descriptor.onDone)
        }
    }
}
