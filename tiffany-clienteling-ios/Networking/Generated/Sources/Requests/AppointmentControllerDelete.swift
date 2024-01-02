/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation
import Moya

/// @summary Cancel an interaction.
/// @description Cancel an interaction.
struct AppointmentControllerDelete: TargetType {
    ///Appointment id.
    let appointmentId: String

    init(appointmentId: String) {
        self.appointmentId = appointmentId
    }

    var headers: [String: String]? {
        return nil
    }

    var path: String {
        var path = "/appointments/v1/appointments/{appointmentId}"
        let formatter = PathFormatter()
        let appointmentIdSafe = formatter.format(value: self.appointmentId)
        path = path.replacingOccurrences(of: "{appointmentId}", with: appointmentIdSafe)
        return path
    }

    var method: Moya.Method {
        return .delete
    }

    var task: Task {
        return .requestPlain
    }

    var baseURL: URL {
        return Server.selectedServerForOperationName("AppointmentControllerDelete").url
    }
}

extension AppointmentControllerDelete: AccessTokenAuthorizable {
    var authorizationType: AuthorizationType? {
        return .bearer
    }
}

