/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct FormFieldDependentSinglePicklistValue: Codable, Equatable {

    enum FormFieldDependentSinglePicklistValueType: String, Codable, Equatable, CaseIterable {
        case dependentSinglePicklist = "dependentSinglePicklist"
    }

    let dataSource: DependentPicklistDataSource
    /// Field id of the parent field
    let dependsOn: String
    let type: FormFieldDependentSinglePicklistValueType
    let value: String?

    enum CodingKeys: String, CodingKey {
        case dataSource = "dataSource"
        case dependsOn = "dependsOn"
        case type = "type"
        case value = "value"
    }

    init(dataSource: DependentPicklistDataSource, dependsOn: String, type: FormFieldDependentSinglePicklistValueType, value: String? = nil) {
        self.dataSource = dataSource
        self.dependsOn = dependsOn
        self.type = type
        self.value = value
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.dataSource = try container.mkDecode(DependentPicklistDataSource.self, forKey: .dataSource)
        self.dependsOn = try container.mkDecode(String.self, forKey: .dependsOn)
        self.type = try container.mkDecode(FormFieldDependentSinglePicklistValueType.self, forKey: .type)
        self.value = try container.mkDecodeIfPresent(String.self, forKey: .value)
    }
}
