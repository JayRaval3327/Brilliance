// Copyright © 2021 LVMH. All rights reserved.

import Foundation
import MaisonKitUI

/// A consultation event type, usually `inStore` or `virtual` but open to extension.
public typealias ConsultationTypeTitle = String

public extension ConsultationTypeTitle {
    /// The default title for an `inStore` consultation. Override this by updating the translation for `client360.timeline.consultation.type.instore.title`
    static let inStore = MKLocalizedString("client360.timeline.consultation.type.instore.title",
                                           comment: "The type of a consultation that is in-store")
    /// The default title for an `virtual` consultation. Override this by updating the translation for `client360.timeline.consultation.type.virtual.title`
    static let virtual = MKLocalizedString("client360.timeline.consultation.type.virtual.title",
                                           comment: "The type of a consultation that is virtual")
}

public extension TimelineItemDisplayable {

    internal enum ConsultationLabels {
        static let consultationTimelineItemTitle = MKLocalizedString("client360.timeline.consultation.title",
                                                                     comment: "The default title to show on the timeline item for a consultation")
        static let consultationInvitationTimelineItemTitle = MKLocalizedString("client360.timeline.consultation-invitation.title",
                                                                               comment: "The default title to show on the timeline item for a consultation invitation")
    }

    /// Creates a new `TimelineItemDisplayable` instance for the virtual consultation item
    /// - Parameters:
    ///   - consultationId: the ID of the consultation. This is so we can get the details if the item is tapped
    ///   - filterId: a filter ID for this item. This will control when the filter is shown or hidden.
    ///   - date: the date at which the consultation happened. This is so we can get the details if the item is tapped
    ///   - timeRange: the range of time the consultation happened on.
    ///   - advisorName: the name of the advisor that carried or will carry out the consultation.
    ///   - storeName: the name of the store iin which the client advisor that carries out the consultation is attributed to.
    ///   - assets: an array of assets to display in the timeline entry
    /// - Returns: A fully initialized timeline `Item`.
    static func virtualConsultationItem(id consultationId: String,
                                        filterId: TimelineFilterID = .consultation,
                                        date: Date,
                                        timeRange: TimeRange?,
                                        advisorName: String,
                                        storeName: String? = nil,
                                        assets: [MediaType] = []) -> Self {
        let range: String? = timeRange.map { range -> String in
            guard let endTime = range.endTime else {
                return DateFormatter.timeOnlyFormatter.string(from: range.startTime)
            }
            return DateFormatter.shortTimeRangeFormatter.string(from: range.startTime, to: endTime)
        }

        return TimelineItemDisplayable(id: consultationId,
                                       filterId: filterId,
                                       date: date,
                                       title: ConsultationLabels.consultationTimelineItemTitle,
                                       subtitle: range,
                                       footer: storeName.map { String(format: TimelineLabels.advisorAndStoreFooterFormat, advisorName, $0) } ?? advisorName,
                                       mediaItems: assets,
                                       detail: Detail(attributes: [
                                        TypedField(value: .text(lines: [ConsultationTypeTitle.virtual]))
                                       ]))
    }

    /// Creates a new `TimelineItemDisplayable` instance for virtual consultation invitation
    /// - Parameters:
    ///   - invitationId: the ID of the invitation. This is so we can get the details if the item is tapped
    ///   - filterID: a filter ID for this item. This will control when the filter is shown or hidden.
    ///   - date: the date at which the invitation happened. This is so we can get the details if the item is tapped
    ///   - connectID: the id of the meeting to rejoin.
    ///   - advisorName: the name of the advisor that carried or will carry out the consultation.
    ///   - storeName: the name of the store iin which the client advisor that carries out the consultation is attributed to.
    ///   - requireConfirmation: Whether to show the option to confirm or deny this timeline item.
    /// - Returns: A fully initialized timeline `Item`.
    static func virtualConsultationInvitationItem(id invitationId: String,
                                                  filterID: TimelineFilterID = .outreach,
                                                  date: Date,
                                                  connectID: String,
                                                  advisorName: String,
                                                  storeName: String? = nil,
                                                  requireConfirmation: Bool = false) -> Self {

        let action = ActionType.routeDescriptorProvider(routeDescriptorFactory: { _ in
            return VirtualConsultationRouteDescriptor(connectID: connectID) { controller in
                controller.dismiss(animated: true)
            }
        }, preferredPresentationStyle: .modal)
        return TimelineItemDisplayable(id: invitationId,
                                       filterId: filterID,
                                       date: date,
                                       title: ConsultationLabels.consultationInvitationTimelineItemTitle,
                                       subtitle: DateFormatter.timeOnlyFormatter.string(for: date),
                                       footer: storeName.map { String(format: TimelineLabels.advisorAndStoreFooterFormat, advisorName, $0) } ?? advisorName,
                                       detail: Detail(attributes: [
                                        TypedField(value: .text(lines: [ConsultationTypeTitle.virtual]))
                                       ]),
                                       action: action,
                                       requireConfirmation: requireConfirmation)
    }
}
