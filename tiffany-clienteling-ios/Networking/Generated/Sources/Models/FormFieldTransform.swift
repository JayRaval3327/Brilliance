/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct FormFieldTransform: Codable, Equatable {

    /// The type of transform action
    enum FormFieldTransformType: String, Codable, Equatable, CaseIterable {
        case katakanaToRomanji = "KatakanaToRomanji"
        case hangulToLatin = "HangulToLatin"
    }

    /// The Id of the field which triggers the transform action
    let sourceFieldId: String
    /// The type of transform action
    let type: FormFieldTransformType

    enum CodingKeys: String, CodingKey {
        case sourceFieldId = "sourceFieldId"
        case type = "type"
    }

    init(sourceFieldId: String, type: FormFieldTransformType) {
        self.sourceFieldId = sourceFieldId
        self.type = type
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.sourceFieldId = try container.mkDecode(String.self, forKey: .sourceFieldId)
        self.type = try container.mkDecode(FormFieldTransformType.self, forKey: .type)
    }
}
