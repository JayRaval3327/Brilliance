/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct ClientTimelineV3: Codable, Equatable {

    enum ClientTimelineV3Timeline: Codable, Equatable {
        case manualDateInteraction(ManualDateInteraction)
        case manualDateTimeInteraction(ManualDateTimeInteraction)
        case standardInteraction(StandardInteraction)
        case timelineAppointmentEntry(TimelineAppointmentEntry)
        case timelineBirthday(TimelineBirthday)
        case timelineCaseEntry(TimelineCaseEntry)
        case timelineNewsletterEntry(TimelineNewsletterEntry)
        case timelineNpsEntry(TimelineNpsEntry)
        case timelineOpportunityEntry(TimelineOpportunityEntry)
        case timelineTransactionEntry(TimelineTransactionEntry)

        enum CodingKeys: String, CodingKey {
            case type = "type"
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            let discriminator = try container.decode(String.self, forKey: .type)
            switch discriminator {
                case "appointment":
                    self = try .timelineAppointmentEntry(TimelineAppointmentEntry(from: decoder))
                case "birthday":
                    self = try .timelineBirthday(TimelineBirthday(from: decoder))
                case "case":
                    self = try .timelineCaseEntry(TimelineCaseEntry(from: decoder))
                case "manualDateInteraction":
                    self = try .manualDateInteraction(ManualDateInteraction(from: decoder))
                case "manualDateTimeInteraction":
                    self = try .manualDateTimeInteraction(ManualDateTimeInteraction(from: decoder))
                case "newsletter":
                    self = try .timelineNewsletterEntry(TimelineNewsletterEntry(from: decoder))
                case "nps":
                    self = try .timelineNpsEntry(TimelineNpsEntry(from: decoder))
                case "opportunity":
                    self = try .timelineOpportunityEntry(TimelineOpportunityEntry(from: decoder))
                case "standardInteraction":
                    self = try .standardInteraction(StandardInteraction(from: decoder))
                case "transaction":
                    self = try .timelineTransactionEntry(TimelineTransactionEntry(from: decoder))
                default:
                    throw DecodingError.typeMismatch(ClientTimelineV3Timeline.self, 
                                                        DecodingError.Context(codingPath: [], debugDescription: "Could not find discriminator for item"))
                }
        }

        public func encode(to encoder: Encoder) throws {
            switch self {
                case .manualDateInteraction(let wrapped):
                    try wrapped.encode(to: encoder)
                case .manualDateTimeInteraction(let wrapped):
                    try wrapped.encode(to: encoder)
                case .standardInteraction(let wrapped):
                    try wrapped.encode(to: encoder)
                case .timelineAppointmentEntry(let wrapped):
                    try wrapped.encode(to: encoder)
                case .timelineBirthday(let wrapped):
                    try wrapped.encode(to: encoder)
                case .timelineCaseEntry(let wrapped):
                    try wrapped.encode(to: encoder)
                case .timelineNewsletterEntry(let wrapped):
                    try wrapped.encode(to: encoder)
                case .timelineNpsEntry(let wrapped):
                    try wrapped.encode(to: encoder)
                case .timelineOpportunityEntry(let wrapped):
                    try wrapped.encode(to: encoder)
                case .timelineTransactionEntry(let wrapped):
                    try wrapped.encode(to: encoder)
            }
        }
    }

    let timeline: [ClientTimelineV3Timeline]

    enum CodingKeys: String, CodingKey {
        case timeline = "timeline"
    }

    init(timeline: [ClientTimelineV3Timeline]) {
        self.timeline = timeline
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.timeline = try container.mkDecode([ClientTimelineV3Timeline].self, forKey: .timeline)
    }
}
