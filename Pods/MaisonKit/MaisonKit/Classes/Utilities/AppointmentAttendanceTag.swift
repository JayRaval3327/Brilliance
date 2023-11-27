// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKitUI

struct AppointmentAttendanceTag {

    private enum Labels {
        static let didNotAttendTagText = MKLocalizedString("appointments.timeline.appointments-entry.did-not-attend.title",
                                                           comment: "The text to show in the tag if the client hasn't attended the appointment")
    }

    private enum Constants {
        static let didNotAttendStylistVariant = "1"
    }

    let tag: String?
    let tagVariant: String?

    init(didAttend: Bool?) {
        self.tagVariant = didAttend == false ? Constants.didNotAttendStylistVariant: nil
        self.tag = didAttend == false ? Labels.didNotAttendTagText : nil
    }
}
