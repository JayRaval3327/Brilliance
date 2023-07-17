/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import Moya

/// @summary Delete an opportunity product.
/// @description Delete an opportunity product.
struct OpportunitiesControllerDeleteProduct: TargetType {
    ///The ID of the opportunity
    let opportunityId: String
    ///The ID of the opportunity line item
    let opportunityProductId: String

    init(opportunityId: String, opportunityProductId: String) {
        self.opportunityId = opportunityId
        self.opportunityProductId = opportunityProductId
    }

    var headers: [String: String]? {
        return nil
    }

    var path: String {
        var path = "/client360/v2/opportunities/{opportunityId}/products/{opportunityProductId}"
        let formatter = PathFormatter()
        let opportunityIdSafe = formatter.format(value: self.opportunityId)
        path = path.replacingOccurrences(of: "{opportunityId}", with: opportunityIdSafe)
        let opportunityProductIdSafe = formatter.format(value: self.opportunityProductId)
        path = path.replacingOccurrences(of: "{opportunityProductId}", with: opportunityProductIdSafe)
        return path
    }

    var method: Moya.Method {
        return .delete
    }

    var task: Task {
        return .requestPlain
    }

    var baseURL: URL {
        return Server.selectedServerForOperationName("OpportunitiesControllerDeleteProduct").url
    }
}

extension OpportunitiesControllerDeleteProduct: AccessTokenAuthorizable {
    var authorizationType: AuthorizationType? {
        return .bearer
    }
}

