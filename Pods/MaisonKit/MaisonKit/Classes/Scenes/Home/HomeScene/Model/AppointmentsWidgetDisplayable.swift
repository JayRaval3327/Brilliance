// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI

public extension HomeDisplayable.Widget {
    /// A static method that provides the built in appointments widget
    /// - Parameter data: data
    /// - Parameter actionPerformer: a closure with an action to perform in the home screen
    /// - Returns: A widget that shows user's appointments.
    static func appointmentsWidget(data: AppointmentsWidget, actionPerformer: @escaping (ActionType) -> Void) -> HomeDisplayable.Widget {
        return HomeDisplayable.Widget(id: "appointments",
                                      builder: AppointmentsWidgetDisplayable(data: data, performAction: actionPerformer))
    }
}

/// The data for the widget representing appointments of the user
public struct AppointmentsWidget {
    /// the header text of the widget
    let header: String
    /// the title of the widgets
    let title: String
    /// Appointments to display in the widget
    let appointments: [AppointmentWidgetItem]
    /// Creates a new `AppointmentsWidget`
    /// - Parameters:
    ///   - header: the header text of the widget
    ///   - title: the title of the widgets
    ///   - appointments: Appointments to display in the widget
    public init(header: String, title: String, appointments: [AppointmentWidgetItem]) {
        self.header = header
        self.title = title
        self.appointments = appointments
    }
}

/// A widget representing appointments of the user
public struct AppointmentWidgetItem: Identifiable {
    /// ID of the appointment.
    public let id: String
    /// The start time of the appointment.
    public let startTime: Date
    /// The end time of the appointment
    public let endTime: Date
    /// The appointment's subtitle
    public let subtitle: String
    /// The sales advisor's name related to the appointment.
    public let advisor: String
    /// a tag to display for the appointment
    public let tag: TagFactory
    /// Creates a new `AppointmentWidgetItem`
    /// - Parameters:
    ///   - id: ID of the appointment.
    ///   - startTime: The start time of the appointment.
    ///   - endTime: The end time of the appointment
    ///   - subtitle: The appointment's subtitle
    ///   - advisor: The sales advisor's name related to the appointment.
    ///   - tag: a `TagFactory` object to display for the appointment
    public init(id: String, startTime: Date, endTime: Date, subtitle: String, advisor: String, tag: TagFactory) {
        self.id = id
        self.startTime = startTime
        self.endTime = endTime
        self.subtitle = subtitle
        self.advisor = advisor
        self.tag = tag
    }
}

/// A widget that displays appointments to use in the home page
public struct AppointmentsWidgetDisplayable: WidgetDisplayable {
    private let data: AppointmentsWidget
    private let perform: (ActionType) -> Void
    /// Creates a new `AppointmentsWidgetDisplayable`
    /// - Parameter data: The data for the widget representing appointments of the user
    /// - Parameter performAction: a closure with an action to perform
    public init(data: AppointmentsWidget, performAction: @escaping (ActionType) -> Void) {
        self.data = data
        self.perform = performAction
    }

    public func buildWidget() -> some View {
        AppointmentsWidgetView(data: self.data) {
//            self.perform(self.openAppointmentsAction)
        } onItemTapped: { id in
//            self.perform(self.openAppointmentDetailsAction(appointmentID: id))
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
