// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKit
import RegexBuilder

extension Validation where T == String {
    /// Adding Validation from Regex
    /// - Parameter validations: array of `FormSchemeFieldValidation`
    /// - Returns: a new `Validation<String>`
    static func fromRegex(validations: [FormSchemaFieldValidation]?) -> Self {
        guard let validations, !validations.isEmpty else { return .required }
        let closure = { (text: String) in
            do {
                for validation in validations where validation.type == .error {
                    let regex = try Regex(validation.validator.value)
                    if try regex.wholeMatch(in: text) == nil { return false }
                }
            } catch {
                return true
            }
            return true
        }
        return Validation(closure: closure, showIndicator: true)
    }
}

extension GenericForm.Field where Object == AnyFormData {
    // swiftlint:disable:next function_body_length cyclomatic_complexity
    init?(field: FormSchemaField) {
        switch field.value {
        case .formFieldTextValue(let text):
            self = .text(id: field.fieldId,
                         title: field.translationKey.map { MKLocalizedString($0, comment: "The text translation key") },
                         placeHolder: field.translatedPlaceholder,
                         validator: field.isRequired ? .fromRegex(validations: field.validation) : nil,
                         keyboardType: text.uiVariation.keyboardType,
                         textInputAutocapitalization: text.uiVariation == .email ? .never : nil,
                         keyPath: \AnyFormData[dynamicMember: field.fieldId])
        case .formFieldDateValue:
            self = .date(id: field.fieldId,
                         title: field.translationKey.map { MKLocalizedString($0, comment: "The text translation key") },
                         validator: field.isRequired ? .required : nil,
                         keyPath: \AnyFormData[dynamicMember: field.fieldId])
        case .formFieldBirthdayDateValue:
            self = .birthday(id: field.fieldId,
                             title: field.translationKey.map { MKLocalizedString($0, comment: "The birthday translation key") },
                             validator: field.isRequired ? .required : nil,
                             keyPath: \AnyFormData[dynamicMember: field.fieldId])
        case .formFieldMultiPicklistValue(let picklist):
            switch picklist.picklistOptions {
            case .picklistImageOptions(let images):
                self = .multiSelectCarousel(id: field.fieldId,
                                            title: field.translationKey.map { MKLocalizedString($0, comment: "The image picklist translation key") },
                                            items: Array(images),
                                            keyPath: \AnyFormData[dynamicMember: field.fieldId])
            case .picklistTextOptions(let text):
                let options = text.options.map {
                    return SelectionListItem(id: $0.value, title: $0.label)
                }.sorted(by: { $0.title < $1.title })
                if options.count > 5 {
                    self = .nestedMultipleSelection(id: field.fieldId,
                                                  title: field.translationKey.map { MKLocalizedString($0, comment: "The picklist translation key") },
                                                  items: options,
                                                  validator: field.isRequired ? .required : nil,
                                                  keyPath: \AnyFormData[dynamicMember: field.fieldId])
                } else {
                    self = .multiSelectionCloudFormField(id: field.fieldId,
                                                          title: field.title,
                                                          items: options,
                                                          validator: field.isRequired ? .required : nil,
                                                          keyPath: \AnyFormData[dynamicMember: field.fieldId])
                }
            }
        case .formFieldSinglePicklistValue(let picklist):
            switch picklist.picklistOptions {
            case .picklistImageOptions(let images):
                self = .carousel(id: field.fieldId,
                                 title: field.translationKey.map { MKLocalizedString($0, comment: "The image picklist translation key") },
                                 items: Array(images),
                                 keyPath: \AnyFormData[dynamicMember: field.fieldId])
            case .picklistTextOptions(let text):
                let options = text.options.map {
                    return SelectionListItem(id: $0.value, title: $0.label)
                }.sorted(by: { $0.title < $1.title })
                if options.count > 5 {
                    self = .nestedSingleSelection(id: field.fieldId,
                                                  title: field.translationKey.map { MKLocalizedString($0, comment: "The picklist translation key") },
                                                  items: options,
                                                  validator: field.isRequired ? .required : nil,
                                                  keyPath: \AnyFormData[dynamicMember: field.fieldId])
                } else {
                    self = .singleSelectionCloudFormField(id: field.fieldId,
                                                          title: field.title,
                                                          items: options,
                                                          validator: field.isRequired ? .required : nil,
                                                          keyPath: \AnyFormData[dynamicMember: field.fieldId])
                }
            }
        case .formFieldCollapsableElementValue(let accordion):
            self = .accordion(id: field.fieldId,
                              items: [
                                AccordionItem(id: UUID().uuidString,
                                              title: field.title,
                                              content: .html(accordion.content))
                              ])
        case .formFieldBooleanValue(let bool):
            switch bool.uiVariation {
            case .toggle:
                self = .toggle(id: field.fieldId,
                               title: field.title,
                               validator: field.isRequired ? .required : nil,
//                               toggleStyle: .defa,
                               keyPath: \AnyFormData[dynamicMember: field.fieldId])
            case .checkbox:
                self = .checkbox(id: field.fieldId,
                                 title: field.title,
                                 validator: field.isRequired ? .required : nil,
                                 keyPath: \AnyFormData[dynamicMember: field.fieldId])
            }
        case .formFieldDateTimeValue:
            self = .dateTime(id: field.fieldId,
                             title: field.translationKey.map { MKLocalizedString($0, comment: "The text translation key") },
                             validator: field.isRequired ? .required : nil,
                             keyPath: \AnyFormData[dynamicMember: field.fieldId])
        case .formFieldDependentMultiPicklistValue(let picklist):
            let dictionary = picklist.dataSource.mapValues { options in
                return options.map { SelectionListItem(id: $0.value, title: $0.label) }
            }
            self = .dependentMultiSelection(id: field.fieldId,
                                            title: field.title,
                                            itemDictionary: dictionary,
                                            validator: field.isRequired ? .required : nil,
                                            observedKeyPath: \AnyFormData[dynamicMember: picklist.dependsOn],
                                            keyPath: \AnyFormData[dynamicMember: field.fieldId])
        case .formFieldDependentSinglePicklistValue(let picklist):
            let dictionary = picklist.dataSource.mapValues { options in
                return options.map { SelectionListItem(id: $0.value, title: $0.label) }
            }
            self = .dependentSingleSelection(id: field.fieldId,
                                             title: field.title,
                                             itemDictionary: dictionary,
                                             validator: field.isRequired ? .required : nil,
                                             observedKeyPath: \AnyFormData[dynamicMember: picklist.dependsOn],
                                             keyPath: \AnyFormData[dynamicMember: field.fieldId])
        case .formFieldSignatureValue:
            self = .signature(id: field.fieldId,
                              validator: field.isRequired ? .required : nil,
                              keyPath: \AnyFormData[dynamicMember: field.fieldId])
        }
    }
}
//
//import MaisonKitUI
//import StylableSwiftUI
//import SwiftUI
//
///// The default form type toggle style.
///// Shows a system toggle on the trailing edge of the view
//public struct TiffanyFormTypeToggleStyle: FormTypeToggleStyle {
//
//    /// Creates a new `DefaultFormTypeToggleStyle`.
//    public init() { }
//
//    @ViewBuilder
//    public func makeBody(configuration: Configuration) -> some View {
//        self.createToggleGroup(stylistGroup: "form-type-toggle", isSelected: configuration.value) {
//            HStack(spacing: 0) {
//                self.createLeadingIcon(configuration: configuration)
//                self.createTitleAndBadge(configuration: configuration)
//                Spacer()
//                self.createSubtitle(configuration: configuration)
//                Toggle("", isOn: configuration.$value)
//                    .tint(.mint)
//                self.createTrailingIcon(configuration: configuration)
//            }
//        }
//    }
//}
//
//
//public extension FormTypeToggleStyle where Self == DefaultFormTypeToggleStyle {
//
//    /// Convenience var to create a new `FormTypeToggleStyle` of type `DefaultFormTypeToggleStyle`
//    static var tiffanyDefault: some FormTypeToggleStyle { return TiffanyFormTypeToggleStyle() }
//}
//
//extension FormTypeToggleStyle {
//    @ViewBuilder
//    func createTrailingIcon(configuration: FormTypeToggleStyleConfiguration) -> some View {
//        if let icon = configuration.trailingIcon {
//            Spacer().frame(width: 5)
//            icon
//        }
//    }
//
//    @ViewBuilder
//    func createTitleAndBadge(configuration: FormTypeToggleStyleConfiguration) -> some View {
//        HStack(spacing: 5) {
//            configuration.title
//            if let badge = configuration.badge {
//                badge
//            }
//        }
//    }
//
//    @ViewBuilder
//    func createSubtitle(configuration: FormTypeToggleStyleConfiguration) -> some View {
//        if let subtitle = configuration.subtitle {
//            subtitle
//        }
//    }
//
//    @ViewBuilder
//    func createLeadingIcon(configuration: FormTypeToggleStyleConfiguration) -> some View {
//        if let icon = configuration.icon {
//            icon
//            Spacer().frame(width: 8)
//        }
//    }
//
//    @ViewBuilder
//    func createToggleGroup<V: View>(stylistGroup: String, isSelected: Bool, @ViewBuilder _ content: @escaping () -> V) -> some View {
//        StylableGroup(StylistIdentifier.buildFullIdentifier(for: stylistGroup, variant: isSelected ? "selected" : nil)) {
//            HStack(spacing: 0) {
//                content()
//            }
//        }
//    }
//}
