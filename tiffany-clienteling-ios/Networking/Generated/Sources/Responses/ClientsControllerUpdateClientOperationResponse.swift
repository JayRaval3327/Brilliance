/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import Combine

enum ClientsControllerUpdateClientResponses {
    case noContentResponse(Void)
    case status400([RecordUpdateOrCreationIssue])
    case unauthorizedError(JSON)
    case notFoundError(JSON)
    case status500(RecordUpdateOrCreationInternalServerError)
}

extension Publisher where Output == ClientsControllerUpdateClientResponses {
    func unwrapDefaultSuccessResponse() -> Publishers.TryMap<Self, Void> {
        self.tryMap { response in
            switch response {
            case .noContentResponse(let value):
                return value
            default:
                throw DefaultAPIError()
            }
        }
    }
}
