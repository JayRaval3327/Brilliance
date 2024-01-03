/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation
import Moya

/// @summary Delete an opportunity.
/// @description Delete an opportunity.
struct OpportunitiesControllerDeleteOpportunity: TargetType {
    ///The ID of the opportunity
    let opportunityId: String

    init(opportunityId: String) {
        self.opportunityId = opportunityId
    }

    var headers: [String: String]? {
        return nil
    }

    var path: String {
        var path = "/client360/v1/opportunities/{opportunityId}"
        let formatter = PathFormatter()
        let opportunityIdSafe = formatter.format(value: self.opportunityId)
        path = path.replacingOccurrences(of: "{opportunityId}", with: opportunityIdSafe)
        return path
    }

    var method: Moya.Method {
        return .delete
    }

    var task: Task {
        return .requestPlain
    }

    var baseURL: URL {
        return Server.selectedServerForOperationName("OpportunitiesControllerDeleteOpportunity").url
    }
}

extension OpportunitiesControllerDeleteOpportunity: AccessTokenAuthorizable {
    var authorizationType: AuthorizationType? {
        return .bearer
    }
}

