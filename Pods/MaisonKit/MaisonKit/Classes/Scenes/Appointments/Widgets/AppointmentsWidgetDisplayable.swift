// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import Combine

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
