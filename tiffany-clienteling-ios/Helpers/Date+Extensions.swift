//
//  Date+Extensions.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 22/11/2023.
//

import Foundation
extension Date {
    static var yesterday: Date { return Date().dayBefore }
    static var tomorrow: Date { return Date().dayAfter }
    var dayBefore: Date {
        return Calendar.current.date(byAdding: .day, value: -1, to: noon)!
    }
    var dayAfter: Date {
        return Calendar.current.date(byAdding: .day, value: 1, to: noon)!
    }
    var noon: Date {
        return Calendar.current.date(bySettingHour: 12, minute: 0, second: 0, of: self)!
    }
    var month: Int {
        return Calendar.current.component(.month, from: self)
    }
    var isLastDayOfMonth: Bool {
        return dayAfter.month != month
    }
}

extension Date {
    static func dateTime(date: Date, time: Date, calendar: Calendar = .current) -> Date? {
        let dateComponents = calendar.dateComponents([.day, .month, .year], from: date)
        let timeComponents = calendar.dateComponents([.minute, .hour], from: time)
        return calendar.date(from: DateComponents(year: dateComponents.year,
                                                  month: dateComponents.month,
                                                  day: dateComponents.day,
                                                  hour: timeComponents.hour,
                                                  minute: timeComponents.minute))
    }
}
