/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import Moya

/// @summary Get jewellery-box spending breakdown by ECM id
struct TransactionsControllerJewelleryBoxSpendingBreakdown: TargetType {
    ///User ECM id
    let ecmId: String

    init(ecmId: String) {
        self.ecmId = ecmId
    }

    var headers: [String: String]? {
        return nil
    }

    var path: String {
        var path = "/transactions/v2/transactions/jewellery-box/{ecmId}/spending-breakdown"
        let formatter = PathFormatter()
        let ecmIdSafe = formatter.format(value: self.ecmId)
        path = path.replacingOccurrences(of: "{ecmId}", with: ecmIdSafe)
        return path
    }

    var method: Moya.Method {
        return .get
    }

    var task: Task {
        return .requestPlain
    }

    var baseURL: URL {
        return Server.selectedServerForOperationName("TransactionsControllerJewelleryBoxSpendingBreakdown").url
    }
}

extension TransactionsControllerJewelleryBoxSpendingBreakdown: AccessTokenAuthorizable {
    var authorizationType: AuthorizationType? {
        return .bearer
    }
}

