// Copyright © 2023 LVMH. All rights reserved.

import Foundation

public extension TimelineItemDisplayable {

    // swiftlint:disable line_length
    /// Creates a new `TimelineItemDisplayable` instance
    /// - Parameters:
    ///   - consultationId: the ID of the consultation. This is so we can get the details if the item is tapped
    ///   - filterId: a filter ID for this item. This will control when the filter is shown or hidden.
    ///   - date: the date at which the consultation happened. This is so we can get the details if the item is tapped
    ///   - consultationType: the type of consultation; usually `.inStore` or `.virtual` but can be any other (localized) string.
    ///   - timeRange: the range of time the consultation happened on.
    ///   - advisorName: the name of the advisor that carried or will carry out the consultation.
    ///   - storeName: the name of the store iin which the client advisor that carries out the consultation is attributed to.
    /// - Returns: A fully initialized timeline `Item`.
    @available(*, unavailable, message: "Deprecated on version 0.29.0. `TimelineItemDisplayable.consultationItem` has been deprecated in favor of `TimelineItemDisplayable.appointmentItem` with the same parameters.")
    // swiftlint:enable line_length
    static func consultationItem(id consultationId: String,
                                 filterId: TimelineFilterID = .consultation,
                                 date: Date,
                                 consultationType: ConsultationTypeTitle,
                                 timeRange: TimeRange?,
                                 advisorName: String,
                                 storeName: String? = nil) -> Self {
        return Self.appointmentItem(id: consultationId,
                                    filterId: filterId,
                                    date: date,
                                    consultationType: consultationType,
                                    timeRange: timeRange,
                                    advisorName: advisorName,
                                    storeName: storeName)
    }

    /// Creates a new `TimelineItemDisplayable` instance for the appointment item
    /// - Parameters:
    ///   - appointmentId: the ID of the consultation. This is so we can get the details if the item is tapped
    ///   - filterId: a filter ID for this item. This will control when the filter is shown or hidden.
    ///   - date: the date at which the consultation happened. This is so we can get the details if the item is tapped
    ///   - didClientAttend: Whether or not the client has attended, pass `nil` if that information is not available.Z
    ///   - consultationType: the type of consultation; usually `.inStore` or `.virtual` but can be any other (localized) string.
    ///   - timeRange: the range of time the consultation happened on.
    ///   - advisorName: the name of the advisor that carried or will carry out the consultation.
    ///   - storeName: the name of the store iin which the client advisor that carries out the consultation is attributed to.
    /// - Returns: A fully initialized timeline `Item`.
    static func appointmentItem(id appointmentId: String,
                                filterId: TimelineFilterID = .consultation,
                                date: Date,
                                didClientAttend: Bool? = nil,
                                consultationType: ConsultationTypeTitle,
                                timeRange: TimeRange?,
                                advisorName: String,
                                storeName: String? = nil) -> Self {
        let range: String? = timeRange.map { range -> String in
            guard let endTime = range.endTime else {
                return DateFormatter.timeOnlyFormatter.string(from: range.startTime)
            }
            return DateFormatter.shortTimeRangeFormatter.string(from: range.startTime, to: endTime)
        }
        let action = ActionType.routeDescriptorProvider(routeDescriptorFactory: { _ in
            AppointmentDetailsRouteDescriptor(appointmentID: appointmentId, allowClient360Navigation: false)
        })
        let attendance = AppointmentAttendanceTag(didAttend: didClientAttend)
        return TimelineItemDisplayable(id: appointmentId,
                                       filterId: filterId,
                                       date: date,
                                       title: ConsultationLabels.consultationTimelineItemTitle,
                                       subtitle: range,
                                       footer: storeName.map { String(format: TimelineLabels.advisorAndStoreFooterFormat, advisorName, $0) } ?? advisorName,
                                       tag: attendance.tag,
                                       tagVariant: attendance.tagVariant,
                                       detail: Detail(attributes: [
                                        TypedField(value: .text(lines: [consultationType]))
                                       ]),
                                       action: action)
    }

}
