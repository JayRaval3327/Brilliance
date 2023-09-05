// Copyright © 2023 LVMH. All rights reserved.

import Foundation

extension DateFormatter {
    convenience init(dateFormat: String, calendar: Calendar = .autoupdatingCurrent, locale: Locale = .autoupdatingCurrent) {
        self.init()
        self.calendar = calendar
        self.locale = locale
        self.setLocalizedDateFormatFromTemplate(dateFormat)
    }
}
