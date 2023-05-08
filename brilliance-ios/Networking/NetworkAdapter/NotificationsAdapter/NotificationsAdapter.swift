// Copyright © 2021 LVMH. All rights reserved.

import Foundation
import Combine
import MaisonKit

extension NetworkAdapter {

    func registerForNotifications(token: String) -> AnyPublisher<Void, ErrorDisplayable> {
        self.networking.subscriptionControllerPatch(patchSubscriptionBody: PatchSubscriptionBody(notificationTypes: [.pblPaymentMade],
                                                                                                 userDeviceToken: token))
        .unwrapDefaultSuccessResponse()
        .mapToViewModel { _ in }
    }
}
