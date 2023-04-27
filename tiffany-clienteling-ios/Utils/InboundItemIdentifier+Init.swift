// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import MaisonKit

extension InboundItemIdentifier {
    init?(pushNotificationCategoryIdentifier: String) {
        switch pushNotificationCategoryIdentifier {
        case NotificationType.pblPaymentMade.rawValue:
            self = .paymentMadeNotification
        default:
            return nil
        }
    }
}
