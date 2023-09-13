// Copyright © 2022 LVMH. All rights reserved.

import Foundation

enum AppointmentTimelineEntryLabels {
    static let clientNameTitle = MKLocalizedString("appointments.timeline.appointments-entry.client.title",
                                                   comment: "Title for the timeline entry detail for client")
    static let categoryTitle = MKLocalizedString("appointments.timeline.appointments-entry.category.title",
                                                 comment: "Title for the timeline entry detail for category")
    static let unassigned = MKLocalizedString("appointments.timeline.appointments-entry.ca-unassigned",
                                              comment: "Unassigned label. this should be displayed when we there is no advisor for the appointment.")
}
