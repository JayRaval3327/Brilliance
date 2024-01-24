// Copyright © 2023 LVMH. All rights reserved.

import MaisonKitUI
import SwiftUI
/// A widget that displays tasks to use in the home page
public struct TasksWidgetDisplayable: WidgetDisplayable {

    private let perform: (ActionType) -> Void
    private let handler: WidgetDataHandler<TasksWidget>

    /// Creates a new `TasksWidgetDisplayable`
    /// - Parameter perform: a closure with an action to perform
    /// - Parameter handler: The data handler for this widget.
    public init(perform: @escaping (ActionType) -> Void,
                handler: WidgetDataHandler<TasksWidget>) {
        self.perform = perform
        self.handler = handler
    }

    public func buildWidget() -> some View {
        TasksWidgetView(dataHandler: self.handler) {
            self.perform(self.openTasksAction)
        } onItemTapped: { id in
            self.perform(self.openDetailsAction(taskId: id))
        }
    }

    private var openTasksAction: ActionType {
        return .routeDescriptorProvider(routeDescriptorFactory: { _ in
            TasksRouteDescriptor()
        }, preferredPresentationStyle: .push)
    }

    private func openDetailsAction(taskId: String) -> ActionType {
        return .routeDescriptorProvider(routeDescriptorFactory: { _ in
            TaskDetailsRouteDescriptor(taskID: taskId)
        }, preferredPresentationStyle: .push)
    }
}
