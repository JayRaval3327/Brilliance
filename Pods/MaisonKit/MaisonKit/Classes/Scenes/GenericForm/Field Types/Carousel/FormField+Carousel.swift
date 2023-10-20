// Copyright © 2023 LVMH. All rights reserved.

import Foundation

public extension GenericForm.Field {

    /// Creates a new generic form field for a carousel picklist
    /// - Parameters:
    ///   - id: The ID of this field
    ///   - title: Optional, The title for the field, shown in the form field above the carousel.
    ///   - items: the image carousel data
    ///   - validator: a validation closure
    ///   - keyPath: the key path to use to update the values in the object
    /// - Returns: A new `GenericForm.Field` that shows a carousel
    static func carousel(id: FieldID,
                         title: String?,
                         items: [ImageCarouselData],
                         validator: Validation<ImageCarouselData?>? = nil,
                         keyPath: WritableKeyPath<Object, ImageCarouselData?>) -> GenericForm.Field<Object> {
        let validationClosure = Self.buildValidationClosure(for: validator, keyPath: keyPath)
        return GenericForm.Field(id: id, validationClosure: validationClosure) { subject, isReadOnly, error in
            if isReadOnly {
                ReadTextFormField(fieldID: id, title: title, value: subject.value[keyPath: keyPath]?.subtitle)
            } else {
                ImageCarouselFormField(fieldID: id,
                                       title: title,
                                       subject: subject,
                                       items: items,
                                       validator: validator,
                                       keyPath: keyPath,
                                       error: error)
            }
        }
    }

    /// Creates a new generic form field for a carousel picklist
    /// - Parameters:
    ///   - id: The ID of this field
    ///   - title: Optional, The title for the field, shown in the form field above the carousel.
    ///   - items: the image carousel data
    ///   - validator: a validation closure
    ///   - keyPath: the key path to use to update the values in the object
    /// - Returns: A new `GenericForm.Field` that shows a carousel
    static func multiSelectCarousel(id: FieldID,
                                    title: String?,
                                    items: [ImageCarouselData],
                                    validator: Validation<[ImageCarouselData]>? = nil,
                                    keyPath: WritableKeyPath<Object, [ImageCarouselData]>) -> GenericForm.Field<Object> {
        let validationClosure = Self.buildValidationClosure(for: validator, keyPath: keyPath)
        return GenericForm.Field(id: id, validationClosure: validationClosure) { subject, isReadOnly, error in
            if isReadOnly {
                ReadTextFormField(fieldID: id,
                                  title: title,
                                  value: subject.value[keyPath: keyPath].map { $0.subtitle }.joined(separator: ", "))
            } else {
                MultiSelectImageCarouselFormField(fieldID: id,
                                                  title: title,
                                                  subject: subject,
                                                  items: items,
                                                  validator: validator,
                                                  keyPath: keyPath,
                                                  error: error)
            }
        }
    }
}
