// Copyright © 2023 LVMH. All rights reserved.

import Foundation

extension DateFormatter {
    convenience init(dateFormat: String, calendar: Calendar = Calendar.current) {
        self.init()
        self.setLocalizedDateFormatFromTemplate(dateFormat)
        self.calendar = calendar
    }
}
