/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct Widgets: Codable, Equatable {

    let appointments: AppointmentsWidget
    let kpi: UserKpiWidget
    let news: NewsWidget

    enum CodingKeys: String, CodingKey {
        case appointments = "appointments"
        case kpi = "kpi"
        case news = "news"
    }

    init(appointments: AppointmentsWidget, kpi: UserKpiWidget, news: NewsWidget) {
        self.appointments = appointments
        self.kpi = kpi
        self.news = news
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.appointments = try container.mkDecode(AppointmentsWidget.self, forKey: .appointments)
        self.kpi = try container.mkDecode(UserKpiWidget.self, forKey: .kpi)
        self.news = try container.mkDecode(NewsWidget.self, forKey: .news)
    }
}
