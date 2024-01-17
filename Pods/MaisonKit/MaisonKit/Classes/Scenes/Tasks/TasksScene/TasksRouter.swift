//  Copyright © 2023 LVMH. All rights reserved.

public protocol TasksRouter {

    /// Presents the task details scene
    /// - Parameter taskID: The ID of the task to present
    func presentTaskDetails(taskID: String)

    /// Presents the tasks filters
    /// - Parameters:
    ///   - selectedFilters: a set of selected filters to display on the filters scene. This is a subset of the `filters`.
    ///   - filters: a set of filters that are available to be selected. This is a superset of `selectedFilters`.
    ///   - onDone: a closure to call when the user has finished selecting filters with the list of newly selected filters.
    func presentFilters(selectedFilters: SelectedFilters,
                        filters: [FilterData],
                        onDone: @escaping (SelectedFilters) -> Void)
}

final class DefaultTasksRouter: Router<TasksViewController>, TasksRouter {

    private enum Labels {
        static let filtersTitle = MKLocalizedString("tasks.filters.title", comment: "The title for the tasks filters")
        static let filtersDoneButtonTitle = MKLocalizedString("tasks.filters.done",
                                                              comment: "The title for the tasks filters done button")
    }

    func presentTaskDetails(taskID: String) {
        let scene = self.factory.retrieveScene(with: TaskDetailsRouteDescriptor(taskID: taskID))
        let controller = self.factory.createViewController(scene)
        self.push(controller)
    }

    func presentFilters(selectedFilters: SelectedFilters,
                        filters: [FilterData],
                        onDone: @escaping (SelectedFilters) -> Void) {
        let scene = self.factory.retrieveScene(with: TasksFiltersRouteDescriptor(
            selectedFilters: selectedFilters,
            filters: filters,
            title: Labels.filtersTitle,
            onDismiss: { controllerToDismiss in
                controllerToDismiss.dismiss(animated: true, completion: nil)
            },
            doneButtonTitle: Labels.filtersDoneButtonTitle,
            shouldShowToolbar: true,
            onDone: { controllerToDismiss, criteria in
                onDone(criteria)
                controllerToDismiss.dismiss(animated: true, completion: nil)
            }
        ))

        let controller = self.factory.createViewController(scene)
        self.presentModally(controller)
    }
}
