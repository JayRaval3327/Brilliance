/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct FormSchemaSection: Codable, Equatable {

    /// Array of form fields
    let fields: [FormSchemaField]
    /// Title of the section in the form. Value will be a key that will be used for translation
    let sectionTitle: String?

    enum CodingKeys: String, CodingKey {
        case fields = "fields"
        case sectionTitle = "sectionTitle"
    }

    init(fields: [FormSchemaField], sectionTitle: String? = nil) {
        self.fields = fields
        self.sectionTitle = sectionTitle
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.fields = try container.mkDecode([FormSchemaField].self, forKey: .fields)
        self.sectionTitle = try container.mkDecodeIfPresent(String.self, forKey: .sectionTitle)
    }
}
