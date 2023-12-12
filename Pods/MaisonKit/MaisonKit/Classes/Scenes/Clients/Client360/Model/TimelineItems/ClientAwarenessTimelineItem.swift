// Copyright © 2023 LVMH. All rights reserved.

import Foundation

public extension TimelineItemDisplayable {

    /// The reason of contacting the client
    struct ClientAwarenessType: ExpressibleByStringLiteral {
        public let rawValue: String

        public init(stringLiteral value: StringLiteralType) {
            self.rawValue = value
        }

        /// Book an appointment contact reason
        public static let bookAppoinment = ClientAwarenessType(stringLiteral: Labels.bookAppoinmentTitle)
        /// Cancel an appointment contact reason
        public static let cancelAppoinment = ClientAwarenessType(stringLiteral: Labels.cancelAppoinmentTitle)
        /// Edit an appointment contact reason
        public static let editAppoinment = ClientAwarenessType(stringLiteral: Labels.editAppoinmentTitle)
    }

    private enum Labels {
        // swiftlint:disable line_length
        static let timelineItemTitle = MKLocalizedString("client360.timeline.client-awareness.title",
                                                         comment: "The default title to show on the timeline item for a client awareness event. This means that we are in the process of making the client aware e.g. 'informing the client' of something.")
        // swiftlint:enable line_length
        static let bookAppoinmentTitle = MKLocalizedString("client360.timeline.client-awareness.book-appointment.subtitle",
                                                           comment: "The subtitle to show on the client awareness timeline item for book an appointment awareness reason")
        static let cancelAppoinmentTitle = MKLocalizedString("client360.timeline.client-awareness.cancel-appointment.subtitle",
                                                             comment: "The subtitle to show on the client awareness timeline item for cancel an appointment awareness reason")
        static let editAppoinmentTitle = MKLocalizedString("client360.timeline.client-awareness.edit-appointment.subtitle",
                                                           comment: "The subtitle to show on the client awareness timeline item for edit an appointment awareness reason")
    }

    // swiftlint:disable function_parameter_count
    /// Creates a new `TimelineItemDisplayable` instance formatted for a client awareness item
    /// - Parameters:
    ///   - outreachId: the ID of the outreach. This is so we can get the details if the item is tapped
    ///   - filterId: a filter ID for this item. This will control when the filter is shown or hidden.
    ///   - date: the date of this entry.
    ///   - channelName: the channel that was used to perform this outreach
    ///   - advisorName: the name of the advisor that made the outreach
    ///   - storeName: optional. The name of the store that the advisor made the outreach from.
    ///   - messageType: The reason of contacting the client
    ///   - requireConfirmation: Whether to show the option to confirm or deny this timeline item.
    /// - Returns: A fully initialized timeline `Item`
    static func clientAwareness(id outreachId: String,
                                filterId: TimelineFilterID,
                                date: Date,
                                channelName: String,
                                advisorName: String,
                                storeName: String? = nil,
                                messageType: ClientAwarenessType,
                                requireConfirmation: Bool = false) -> Self {
        return TimelineItemDisplayable(id: outreachId,
                                       filterId: filterId,
                                       date: date,
                                       title: Labels.timelineItemTitle,
                                       subtitle: DateFormatter.timeOnlyFormatter.string(for: date),
                                       footer: storeName.map { String(format: TimelineLabels.advisorAndStoreFooterFormat, advisorName, $0) } ?? advisorName,
                                       detail: Detail(attributes: [
                                        TypedField(value: .text(lines: [channelName]), icon: "icon-app"),
                                        TypedField(value: .text(lines: [messageType.rawValue]))
                                       ].compactMap { $0 }),
                                       requireConfirmation: requireConfirmation)
    }
    // swiftlint:enable function_parameter_count
}
