// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import Combine

public extension HomeDisplayable.Widget {
    /// A static method that provides the built in appointments widget
    /// - Parameter data: data
    /// - Parameter actionPerformer: a closure with an action to perform in the home screen
    /// - Parameter handler: The data handler of the widget
    /// - Returns: A widget that shows user's appointments.
    static func appointmentsWidget(data: AppointmentsWidget,
                                   actionPerformer: @escaping (ActionType) -> Void,
                                   handler: WidgetDataHandler<[AppointmentWidgetItem]>) -> HomeDisplayable.Widget {
        return HomeDisplayable.Widget(id: "appointments",
                                      builder: AppointmentsWidgetDisplayable(data: data,
                                                                             perform: actionPerformer,
                                                                             handler: handler))
    }
}

/// The data for the widget representing appointments of the user
public struct AppointmentsWidget {
    /// the header text of the widget
    let header: String
    /// the title of the widgets
    let title: String
    /// Creates a new `AppointmentsWidget`
    /// - Parameters:
    ///   - header: the header text of the widget
    ///   - title: the title of the widgets
    public init(header: String, title: String) {
        self.header = header
        self.title = title
    }
}

/// A widget that displays appointments to use in the home page
public struct AppointmentsWidgetDisplayable: WidgetDisplayable {
    private let data: AppointmentsWidget
    private let perform: (ActionType) -> Void
    private let handler: WidgetDataHandler<[AppointmentWidgetItem]>
    /// Creates a new `AppointmentsWidgetDisplayable`
    /// - Parameter data: The data for the widget representing appointments of the user
    /// - Parameter perform: a closure with an action to perform
    /// - Parameter handler: The data handler for this widget.
    public init(data: AppointmentsWidget,
                perform: @escaping (ActionType) -> Void,
                handler: WidgetDataHandler<[AppointmentWidgetItem]>) {
        self.data = data
        self.perform = perform
        self.handler = handler
    }

    public func buildWidget() -> some View {
        AppointmentsWidgetView(data: self.data, dataHandler: self.handler) {
            self.perform(self.openAppointmentsAction)
        } onItemTapped: { id in
            self.perform(self.openAppointmentDetailsAction(appointmentID: id))
        }
    }

    private var openAppointmentsAction: ActionType {
        return .routeDescriptorProvider(routeDescriptorFactory: { _ in
            AppointmentsRouteDescriptor()
        }, preferredPresentationStyle: .push)
    }

    private func openAppointmentDetailsAction(appointmentID: String) -> ActionType {
        return .routeDescriptorProvider(routeDescriptorFactory: { _ in
            AppointmentDetailsRouteDescriptor(appointmentID: appointmentID)
        }, preferredPresentationStyle: .push)
    }
}
