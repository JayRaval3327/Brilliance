// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import StylableSwiftUI
import SwiftUI
import Combine

public typealias FieldID = String

public extension GenericForm {

    /// A struct to hold the generic form field.
    struct Field<Object>: Identifiable {

        public let id: FieldID
        /// This makeBody function which creates the main field view.
        /// The first parameter is the subject that holds the object we are filling in the form
        /// The second parameter is a boolean value indicating whether the field should be in read-only mode
        /// The third parameter (optional) is an error to be displayed in the field
        /// The fourth parameter is a closure that will be called if the field wants to present a new scene or perform an action
        let makeBody: (_ data: CurrentValueSubject<Object, Never>,
                       _ isReadOnly: Bool,
                       _ error: Binding<GenericForm.FieldError?>,
                       _ onTap: @escaping (ActionType) -> Void) -> any View
        /// Validation closure manages the field validation.
        let validationClosure: ((Object) -> Bool)?

        /// A constructor to create the generic form field and in addition to recieve a closure to open a scene in a different page.
        /// - Parameters:
        ///   - id: The stable identity of the field. Usually this is the field name.
        ///   - validationClosure: Optional field validation.
        ///   - makeBody: A closure that should build and return the field view.
        ///   The first parameter is the subject that holds the object we are filling in the form
        ///   The second parameter is a boolean value indicating whether the field should be in read-only mode
        ///   The third parameter (optional) is an error to be displayed in the field
        ///   The fourth parameter is a closure that will be called if the field wants to present a new scene or perform an action
        public init<ViewType: View>(id: FieldID,
                                    validationClosure: ((Object) -> Bool)? = nil,
                                    @ViewBuilder makeBody: @escaping (_ data: CurrentValueSubject<Object, Never>,
                                                                      _ isReadOnly: Bool,
                                                                      _ error: Binding<GenericForm.FieldError?>,
                                                                      _ onTap: @escaping (ActionType) -> Void) -> ViewType) {
            self.id = id
            self.makeBody = { subject, isReadOnly, error, closure in
                let wrappedClosure: (ActionType) -> Void = { (actionType: ActionType) in
                    closure(actionType)
                }
                return makeBody(subject, isReadOnly, error, wrappedClosure)
            }
            self.validationClosure = validationClosure
        }
    }
}

public extension GenericForm.Field {

    /// A constructor to create the generic form field and in addition to recieve a closure to open a scene in a different page.
    /// - Parameters:
    ///   - id: The stable identity of the field. Usually this is the field name.
    ///   - validationClosure: Optional field validation.
    ///   - makeBody: A closure that should build and return the field view.
    ///   The first parameter is the subject that holds the object we are filling in the form
    ///   The second parameter is a boolean value indicating whether the field should be in read-only mode
    ///   The third parameter (optional) is an error to be displayed in the field
    ///   The fourth parameter is a closure that will be called if the field wants to present a new scene
    init<ViewType: View, SceneType: Scene>(id: FieldID,
                                           validationClosure: ((Object) -> Bool)? = nil,
                                           @ViewBuilder makeBody: @escaping (_ data: CurrentValueSubject<Object, Never>,
                                                                             _ isReadOnly: Bool,
                                                                             _ error: Binding<GenericForm.FieldError?>,
                                                                             _ onTap: @escaping (SceneType) -> Void) -> ViewType) {
        self.id = id
        self.makeBody = { subject, isReadOnly, error, closure in
            let wrappedClosure: (SceneType) -> Void = { (scene: SceneType) in
                let actionType: ActionType = .sceneProvider(sceneFactory: { _ in AnyScene(scene: scene) },
                                                            preferredPresentationStyle: .modal)
                closure(actionType)
            }
            return makeBody(subject, isReadOnly, error, wrappedClosure)
        }
        self.validationClosure = validationClosure
    }

    /// A constructor to create the generic form field.
    /// - Parameters:
    ///   - id: The stable identity of the field. Usually this is the field name.
    ///   - validationClosure: Optional field validation.
    ///   - makeBody: A closure that should build and return the field view.
    ///   The first parameter is the subject that holds the object we are filling in the form
    ///   The second parameter is a boolean value indicating whether the field should be in read-only mode
    ///   The third parameter (optional) is an error to be displayed in the field
    init<ViewType: View>(id: FieldID,
                         validationClosure: ((Object) -> Bool)? = nil,
                         @ViewBuilder makeBody: @escaping (_ data: CurrentValueSubject<Object, Never>,
                                                           _ isReadOnly: Bool,
                                                           _ error: Binding<GenericForm.FieldError?>) -> ViewType) {
        self.id = id
        self.makeBody = { subject, isReadOnly, error, _ in
            return makeBody(subject, isReadOnly, error)
        }
        self.validationClosure = validationClosure
    }
}

public extension GenericForm.Field {
    /// A static function to convert validation by a specific key path to validation closure on the full data object.
    /// - Parameters:
    ///   - validator: The validation struct for a specific value.
    ///   - keyPath: The object key path the validation should be applyed on.
    /// - Returns: The validation closure that gets the generic for object and return whether the object is valid or not.
    static func buildValidationClosure<T>(for validator: Validation<T>?,
                                          keyPath: WritableKeyPath<Object, T>) -> ((Object) -> Bool)? {
        guard let validator = validator else { return nil }
        return { object in
            return validator.closure(object[keyPath: keyPath])
        }
    }
}
