/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import Moya

/// @summary Get appointments for the current logged in user
/// @description Get appointments for the current logged in user
struct GetAppointmentsV2Appointments: TargetType {
    ///The client ID of the client for whom the appointment is scheduled.
    let clientId: String?
    ///The date representation of the appointment's starting time.
    let startDate: UTCDate?
    ///The date representation of the appointment's ending time.
    let endDate: UTCDate?
    ///True to retrieve appointments of the day based on the CA's timezone
    let today: Bool?

    init(clientId: String?, startDate: UTCDate?, endDate: UTCDate?, today: Bool?) {
        self.clientId = clientId
        self.startDate = startDate
        self.endDate = endDate
        self.today = today
    }

    var headers: [String: String]? {
        return nil
    }

    var path: String {
        return "/appointments/v2/appointments"
    }

    var method: Moya.Method {
        return .get
    }

    var task: Task {
        // Formatting request parameters is tricky business because Moya (or Alamofire?) doesn't have the ability to format
        // each parameter individually. So we always format the value beforehand and then pass it into the url encoder
        let queryEncoder = URLQueryEncoder()
        queryEncoder.dateEncodingStrategy = .formatted(DateFormatter.iso8601Full)
        queryEncoder.encode(self.clientId,
                            forKey: "clientId",
                            explode: true,
                            isDeepObject: false)
        queryEncoder.encode(self.startDate,
                            forKey: "startDate",
                            explode: true,
                            isDeepObject: false)
        queryEncoder.encode(self.endDate,
                            forKey: "endDate",
                            explode: true,
                            isDeepObject: false)
        queryEncoder.encode(self.today,
                            forKey: "today",
                            explode: true,
                            isDeepObject: false)
        // We pass in empty parameters because they are encoded by URLQueryEncoder
        return .requestParameters(parameters: [:],
                                  encoding: queryEncoder)
    }

    var baseURL: URL {
        return Server.selectedServerForOperationName("Get/appointments/v2/appointments").url
    }
}

extension GetAppointmentsV2Appointments: AccessTokenAuthorizable {
    var authorizationType: AuthorizationType? {
        return .bearer
    }
}

