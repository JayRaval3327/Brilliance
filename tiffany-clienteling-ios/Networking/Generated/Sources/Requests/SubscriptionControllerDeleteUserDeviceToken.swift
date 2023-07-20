/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import Moya

/// @summary Unsubscribe user from one device
/// @description Unsubscribe user from one device.
struct SubscriptionControllerDeleteUserDeviceToken: TargetType {
    ///The device token that should be removed from subscriptions
    let deviceToken: String

    init(deviceToken: String) {
        self.deviceToken = deviceToken
    }

    var headers: [String: String]? {
        return nil
    }

    var path: String {
        var path = "/notifications/v1/subscriptions/token/{deviceToken}"
        let formatter = PathFormatter()
        let deviceTokenSafe = formatter.format(value: self.deviceToken)
        path = path.replacingOccurrences(of: "{deviceToken}", with: deviceTokenSafe)
        return path
    }

    var method: Moya.Method {
        return .delete
    }

    var task: Task {
        return .requestPlain
    }

    var baseURL: URL {
        return Server.selectedServerForOperationName("SubscriptionControllerDeleteUserDeviceToken").url
    }
}

extension SubscriptionControllerDeleteUserDeviceToken: AccessTokenAuthorizable {
    var authorizationType: AuthorizationType? {
        return .bearer
    }
}

