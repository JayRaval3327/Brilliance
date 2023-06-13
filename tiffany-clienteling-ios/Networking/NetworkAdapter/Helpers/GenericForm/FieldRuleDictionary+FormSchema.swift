// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKit

extension FieldRuleDictionary<AnyFormData> {
    static func create(schema: FormSchema) -> [Key: Value] {
        return schema.pages
            .flatMap { $0.sections }
            .flatMap { $0.fields }
            .reduce([Key: Value](), { acc, next in
                var acc = acc
                if let rules = next.rules?.compactMap({ GenericForm.Field<AnyFormData>.Rule(rule: $0) }), !rules.isEmpty {
                    acc[next.fieldId] = rules
                }
                return acc
            })

    }
}
extension FieldRuleDictionary<AnyFormData> {
    static func create(sections: [FormSchemaSection]) -> [Key: Value] {
        return sections
            .flatMap(\.fields)
            .reduce([Key: Value](), { acc, next in
                var acc = acc
                if let rules = next.rules?.compactMap({ GenericForm.Field<AnyFormData>.Rule(rule: $0) }), !rules.isEmpty {
                    acc[next.fieldId] = rules
                }
                return acc
            })
        
    }
}
