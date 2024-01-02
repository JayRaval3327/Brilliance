/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation
import Combine

enum PreferencesControllerCreatePreferenceResponses {
    case status200([RecordUpdateOrCreationIssue])
    case status201(DefaultSuccessResponse)
    case noContentResponse(Void)
    case status400([RecordUpdateOrCreationIssue])
    case unauthorizedError(JSON)
    case notFoundError(JSON)
    case status500(RecordUpdateOrCreationInternalServerError)
}

