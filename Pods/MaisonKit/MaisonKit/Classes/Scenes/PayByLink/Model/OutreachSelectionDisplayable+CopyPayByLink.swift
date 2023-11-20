// Copyright © 2022 LVMH. All rights reserved.

import Foundation

public extension OutreachSelectionEntry {

    private enum Labels {
        static let copyPayByLinkTitle = MKLocalizedString("pay-by-link.confirm-order.action-sheet.copy-button.title",
                                                          comment: "The title for the pay by link confirmation screen")
    }

    /// The outreach selection entry for copying a pay by link action
    /// - Parameter orderID: The ID of the order that was recently created
    /// - Returns: An outreach selection entry action that will present the `PBLCopyLinkRouteDescriptor`
    static func copyPayByLinkAction(orderID: String) -> OutreachSelectionEntry {
        return .customAction(item: OutreachSelectionItemDisplayable(icon: .styledImage(identifier: "icon-copy"),
                                                                    title: Labels.copyPayByLinkTitle,
                                                                    tag: nil,
                                                                    body: nil,
                                                                    trailingIcon: .styledImage(identifier: "icon-right")),
                             action: .routeDescriptorProvider(routeDescriptorFactory: { actionTypeHandler in
            return PBLCopyLinkRouteDescriptor(orderId: orderID, onDone: { controller in
                actionTypeHandler.onDone?(controller)
            })
        }))
    }
}
