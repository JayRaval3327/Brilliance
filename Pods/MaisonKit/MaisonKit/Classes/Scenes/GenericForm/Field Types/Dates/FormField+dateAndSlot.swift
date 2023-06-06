// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKitUI
import SwiftUI
import Combine

public extension GenericForm.Field {

    private enum Labels {
        static var defaultPlaceholder: String {
            return MKLocalizedString("generic-form.date-and-slot.default-placeholder",
                                     comment: "The default placeholder for the date and slot field in generic form")
        }
    }

    /// Creates generic form date and slot selection field with loading options status
    /// - Parameters:
    ///   - id: The stable identifier for this field
    ///   - title: The title for the field
    ///   - availableSlotsStatus: The available slots with result status
    ///   - formatter: The formatter to use when displaying the selected slot. Defaults to `DateAndSlotFormatter`
    ///   - placeholder: The placeholder to show
    ///   - validator: The object to use for validating the value.
    ///   - keyPath: The data object key path the field value should be taken from
    /// - Returns: A new `GenericForm.Field` configured to show a date and time-slot user interface. Useful for selecting appointments.
    static func dateAndSlot(id: FieldID,
                            title: String?,
                            availableSlotsStatus: AvailableSlotsStatus,
                            formatter: Formatter = DateAndSlotFormatter(),
                            placeholder: String? = nil,
                            validator: Validation<DateAndSlot?>? = nil,
                            keyPath: WritableKeyPath<Object, DateAndSlot?>) -> GenericForm.Field<Object> {
        let validationClosure: ((Object) -> Bool)? = {
            guard let validator else { return nil }
            return { object in
                return validator.closure(object[keyPath: keyPath])
            }
        }()
        return GenericForm.Field(id: id, validationClosure: validationClosure) { subject, isReadOnly, error, actionHandler in
            if isReadOnly {
                ReadTextFormField(title: title, value: formatter.string(for: subject.value[keyPath: keyPath]))
            } else {
                DateAndSlotFormField(fieldID: id,
                                     title: title,
                                     subject: subject,
                                     availableSlotsStatus: availableSlotsStatus,
                                     titleForValue: { formatter.string(for: $0) ?? placeholder ?? Labels.defaultPlaceholder },
                                     validator: validator,
                                     keyPath: keyPath,
                                     actionHandler: actionHandler,
                                     error: error)
            }
        }
    }

    /// Creates generic form date and slot selection field
    /// - Parameters:
    ///   - id: The stable identifier for this field
    ///   - title: The title for the field
    ///   - availableSlotsClosure: A closure to define the available slots by the selected date
    ///   - shouldDisableDate: An optional closure to define the dates to disable. Defaults to `nil`.
    ///   - formatter: The formatter to use when displaying the selected slot. Defaults to `DateAndSlotFormatter`
    ///   - validator: The object to use for validating the value.
    ///   - keyPath: The data object key path the field value should be taken from
    /// - Returns: A new `GenericForm.Field` configured to show a date and time-slot user interface. Useful for selecting appointments.
    static func dateAndSlot(id: FieldID,
                            title: String?,
                            availableSlotsClosure: @escaping (Date) -> [CalendarSlot],
                            shouldDisableDate: ((Date) -> Bool)? = nil,
                            formatter: Formatter = DateAndSlotFormatter(),
                            validator: Validation<DateAndSlot?>? = nil,
                            keyPath: WritableKeyPath<Object, DateAndSlot?>) -> GenericForm.Field<Object> {
        Self.dateAndSlot(id: id,
                         title: title,
                         availableSlotsStatus: .found(AvailableSlotsData(availableSlotsClosure: availableSlotsClosure,
                                                                         shouldDisableDate: shouldDisableDate)),
                         formatter: formatter,
                         validator: validator,
                         keyPath: keyPath)
    }
}

private struct DateAndSlotFormField<Object>: View {

    private let fieldID: FieldID
    private let title: String?
    private let subject: CurrentValueSubject<Object, Never>
    private let availableSlotsStatus: AvailableSlotsStatus
    private let titleForValue: (DateAndSlot?) -> String
    private let validator: Validation<DateAndSlot?>?
    private let keyPath: WritableKeyPath<Object, DateAndSlot?>
    private let actionHandler: (ActionType) -> Void
    @Binding private var error: GenericForm.FieldError?

    init(fieldID: FieldID,
         title: String?,
         subject: CurrentValueSubject<Object, Never>,
         availableSlotsStatus: AvailableSlotsStatus,
         titleForValue: @escaping (DateAndSlot?) -> String,
         validator: Validation<DateAndSlot?>?,
         keyPath: WritableKeyPath<Object, DateAndSlot?>,
         actionHandler: @escaping (ActionType) -> Void,
         error: Binding<GenericForm.FieldError?>) {
        self.fieldID = fieldID
        self.title = title
        self.subject = subject
        self.titleForValue = titleForValue
        self.availableSlotsStatus = availableSlotsStatus
        self.validator = validator
        self.keyPath = keyPath
        self.actionHandler = actionHandler
        self._error = error
    }

    var body: some View {
        FormField(title: self.title,
                  showRequiredIndicator: self.validator?.showIndicator ?? false,
                  state: FormFieldState(availableSlotsStatus: self.availableSlotsStatus,
                                        error: self.error,
                                        noValue: self.subject.value[keyPath: self.keyPath] == nil),
                  message: self.availableSlotsStatus.errorDescription ?? self.error?.message) {
            FormTypeValue(title: self.titleForValue(subject.value[keyPath: self.keyPath]),
                          icon: .styledImage(identifier: "icon-right"))
            .padding(.horizontal, 10)
            .contentShape(Rectangle())
            .onTapGesture {
                if case .found(let availableSlotsData) = self.availableSlotsStatus {
                    self.presentScene(availableSlotsData: availableSlotsData)
                }
            }
        }
    }

    private func presentScene(availableSlotsData: AvailableSlotsData) {
        self.actionHandler(.sceneProvider(sceneFactory: { onDone in
            let scene = CalendarAndSlotsScene(
                selectedDateAndSlot: subject.value[keyPath: self.keyPath],
                pageTitle: self.title ?? "",
                getAvailableSlots: availableSlotsData.availableSlotsClosure,
                shouldDisableDate: availableSlotsData.shouldDisableDate,
                onDismiss: { controllerToDismiss in
                    onDone?(controllerToDismiss)
                },
                onDone: { selection, controllerToDismiss in
                    self.subject.value[keyPath: self.keyPath] = selection
                    onDone?(controllerToDismiss)
                })
            return AnyScene(scene: scene)
        }, preferredPresentationStyle: .modal))
    }
}

private extension FormFieldState {
    init?(availableSlotsStatus: AvailableSlotsStatus, error: GenericForm.FieldError?, noValue: Bool) {
        switch availableSlotsStatus {
        case .waiting:
            self = .disabled
        case .loading:
            self = .loading
        case .found:
            if let error {
                self.init(rawValue: error.variant.value)
            } else if noValue {
                self = .placeholder
            } else {
                return nil
            }
        case .failed:
            self = .error
        }
    }
}
