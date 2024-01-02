/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct FormFieldSignatureValue: Codable, Equatable {

    enum FormFieldSignatureValueType: String, Codable, Equatable, CaseIterable {
        case signature = "signature"
    }

    let type: FormFieldSignatureValueType

    enum CodingKeys: String, CodingKey {
        case type = "type"
    }

    init(type: FormFieldSignatureValueType) {
        self.type = type
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.type = try container.mkDecode(FormFieldSignatureValueType.self, forKey: .type)
    }
}
