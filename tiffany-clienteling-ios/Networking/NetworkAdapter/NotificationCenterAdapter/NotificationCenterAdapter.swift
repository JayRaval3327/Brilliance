// Copyright © 2021 LVMH. All rights reserved.

import Foundation
import Combine
import MaisonKit

extension NetworkAdapter: NotificationCenterAdapter {
    func getNotificationCenterItems() -> AnyPublisher<Result<NotificationCenterDisplayable, ErrorDisplayable>, Error> {
        self.networking.notificationsControllerFindAll(read: nil, createdAfter: nil, createdBefore: nil)
            .unwrapDefaultSuccessResponse()
            .mapToResultViewModel { notifications in
                NotificationCenterDisplayable(notifications: notifications)
            }
    }

    func markItemAsRead(itemID: NotificationCenterRow.ID) -> VoidResultPublisher {
        self.networking.notificationsControllerPatch(notificationId: itemID,
                                                     patchNotificationBody: PatchNotificationBody(isRead: true))
        .unwrapDefaultSuccessResponse()
        .mapToResultViewModel { _ in }
    }

    func markItemAsUnread(itemID: NotificationCenterRow.ID) -> VoidResultPublisher {
        self.networking.notificationsControllerPatch(notificationId: itemID,
                                                     patchNotificationBody: PatchNotificationBody(isRead: false))
        .unwrapDefaultSuccessResponse()
        .mapToResultViewModel { _ in }
    }
}

private extension NotificationCenterDisplayable {
    init(notifications: Notifications) {
        self.init(items: notifications.notifications.compactMap { notification -> NotificationCenterItem? in
            guard let client = notification.client else { return nil }
            switch notification.metadata {
            case .pblPaymentMadeNotification(let paymentMadeNotification):
                return .payByLinkPaymentMade(id: notification.id,
                                             clientID: client.id,
                                             clientName: client.name,
                                             linkID: paymentMadeNotification.payload.transactionId,
                                             date: notification.createdDate.value,
                                             isRead: notification.isRead)
            case .pblURLExpiredNotification(let paymentExpiredNotification):
                return .payByLinkURLExpired(id: notification.id,
                                            clientID: client.id,
                                            clientName: client.name,
                                            linkID: paymentExpiredNotification.payload.interactionId,
                                            date: notification.createdDate.value,
                                            isRead: notification.isRead)
            }
        })
    }
}
