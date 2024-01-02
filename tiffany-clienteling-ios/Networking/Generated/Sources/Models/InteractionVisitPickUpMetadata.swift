/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct InteractionVisitPickUpMetadata: Codable, Equatable {

    enum InteractionVisitPickUpMetadataContext: String, Codable, Equatable, CaseIterable {
        case visitPickUp = "visitPickUp"
    }

    let context: InteractionVisitPickUpMetadataContext
    /// A custom note left by the CA to explain this visit pick up
    let note: String?

    enum CodingKeys: String, CodingKey {
        case context = "context"
        case note = "note"
    }

    init(context: InteractionVisitPickUpMetadataContext, note: String? = nil) {
        self.context = context
        self.note = note
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.context = try container.mkDecode(InteractionVisitPickUpMetadataContext.self, forKey: .context)
        self.note = try container.mkDecodeIfPresent(String.self, forKey: .note)
    }
}
