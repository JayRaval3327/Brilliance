/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import Moya

/// @summary Set appointment attendance status
/// @description Set appointment attendance status
struct PatchAppointmentsV1AppointmentsAppointmentIdAttendanceDidAttend: TargetType {
    ///Appointment id.
    let appointmentId: String
    ///The appointment attendance status
    let didAttend: Bool

    init(appointmentId: String, didAttend: Bool) {
        self.appointmentId = appointmentId
        self.didAttend = didAttend
    }

    var headers: [String: String]? {
        return nil
    }

    var path: String {
        var path = "/appointments/v1/appointments/{appointmentId}/attendance/{didAttend}"
        let formatter = PathFormatter()
        let appointmentIdSafe = formatter.format(value: self.appointmentId)
        path = path.replacingOccurrences(of: "{appointmentId}", with: appointmentIdSafe)
        let didAttendSafe = formatter.format(value: self.didAttend)
        path = path.replacingOccurrences(of: "{didAttend}", with: didAttendSafe)
        return path
    }

    var method: Moya.Method {
        return .patch
    }

    var task: Task {
        return .requestPlain
    }

    var baseURL: URL {
        return Server.selectedServerForOperationName("Patch/appointments/v1/appointments/{appointmentId}/attendance/{didAttend}").url
    }
}

extension PatchAppointmentsV1AppointmentsAppointmentIdAttendanceDidAttend: AccessTokenAuthorizable {
    var authorizationType: AuthorizationType? {
        return .bearer
    }
}

