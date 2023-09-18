// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import Combine

public extension HomeDisplayable.Widget {
    /// A static method that provides the built in appointments widget
    /// - Parameter actionPerformer: a closure with an action to perform in the home screen
    /// - Parameter handler: The data handler of the widget
    /// - Returns: A widget that shows user's appointments.
    static func appointmentsWidget(actionPerformer: @escaping (ActionType) -> Void,
                                   handler: WidgetDataHandler<AppointmentsWidget>) -> HomeDisplayable.Widget {
        return HomeDisplayable.Widget(id: "appointments",
                                      builder: AppointmentsWidgetDisplayable(perform: actionPerformer,
                                                                             handler: handler))
    }
}

/// The data for the widget representing appointments of the user
public struct AppointmentsWidget {
    /// the title of the widgets
    let title: String
    /// The appointments to show inside the widget
    let appointments: [AppointmentWidgetItem]
    /// Creates a new `AppointmentsWidget`
    /// - Parameters:
    ///   - title: the title of the appointments widgets
    ///   - appointments: all the apppointments to show in the widget
    public init(title: String, appointments: [AppointmentWidgetItem]) {
        self.title = title
        self.appointments = appointments
    }
}

/// A widget that displays appointments to use in the home page
public struct AppointmentsWidgetDisplayable: WidgetDisplayable {
    private let perform: (ActionType) -> Void
    private let handler: WidgetDataHandler<AppointmentsWidget>
    /// Creates a new `AppointmentsWidgetDisplayable`
    /// - Parameter perform: a closure with an action to perform
    /// - Parameter handler: The data handler for this widget.
    public init(perform: @escaping (ActionType) -> Void,
                handler: WidgetDataHandler<AppointmentsWidget>) {
        self.perform = perform
        self.handler = handler
    }

    public func buildWidget() -> some View {
        AppointmentsWidgetView(dataHandler: self.handler) {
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
