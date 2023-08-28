/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct NewsWidget: Codable, Equatable {

    enum NewsWidgetType: String, Codable, Equatable, CaseIterable {
        case news = "news"
    }

    let news: [News]
    let type: NewsWidgetType?

    enum CodingKeys: String, CodingKey {
        case news = "news"
        case type = "type"
    }

    init(news: [News], type: NewsWidgetType? = nil) {
        self.news = news
        self.type = type
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.news = try container.mkDecode([News].self, forKey: .news)
        self.type = try container.mkDecodeIfPresent(NewsWidgetType.self, forKey: .type)
    }
}
