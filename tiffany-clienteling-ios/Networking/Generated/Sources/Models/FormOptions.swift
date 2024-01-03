/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct FormOptions: Codable, Equatable {

    /// Array of form fields representing the form options
    let formOptions: [FormSchemaField]

    enum CodingKeys: String, CodingKey {
        case formOptions = "formOptions"
    }

    init(formOptions: [FormSchemaField]) {
        self.formOptions = formOptions
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.formOptions = try container.mkDecode([FormSchemaField].self, forKey: .formOptions)
    }
}
