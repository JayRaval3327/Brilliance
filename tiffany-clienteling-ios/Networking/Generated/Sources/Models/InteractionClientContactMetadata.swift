/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct InteractionClientContactMetadata: Codable, Equatable {

    enum InteractionClientContactMetadataContext: String, Codable, Equatable, CaseIterable {
        case clientContact = "clientContact"
    }

    let context: InteractionClientContactMetadataContext
    /// A custom note left by the CA to explain this client contact
    let note: String?

    enum CodingKeys: String, CodingKey {
        case context = "context"
        case note = "note"
    }

    init(context: InteractionClientContactMetadataContext, note: String? = nil) {
        self.context = context
        self.note = note
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.context = try container.mkDecode(InteractionClientContactMetadataContext.self, forKey: .context)
        self.note = try container.mkDecodeIfPresent(String.self, forKey: .note)
    }
}
