// Copyright © 2021 LVMH. All rights reserved.

import Foundation

@objc final class AppointmentsNotificationsRegister: NSObject, NotificationsRegistering {
    static func registerNotificationsHandler() {
        InboundItemHandler.default.register(AppointmentAssignedInboundItemRegistration())
        InboundItemHandler.default.register(AppointmentCancelledInboundItemRegistration())
        InboundItemHandler.default.register(AppointmentShowNoShowInboundItemRegistration())
        InboundItemHandler.default.register(AppointmentStartingSoonInboundItemRegistration())
        InboundItemHandler.default.register(AppointmentToAssignInboundItemRegistration())
    }
}
