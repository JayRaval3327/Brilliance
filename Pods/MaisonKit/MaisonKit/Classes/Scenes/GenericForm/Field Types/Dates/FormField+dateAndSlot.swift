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

    /// Creates generic form date and slot selection field
    /// - Parameters:
    ///   - id: The stable identifier for this field
    ///   - title: The title for the field
    ///   - availableSlotsClosure: A closure to define the available slots by the selected date
    ///   - shouldDisableDate: An optional closure to define the dates to disable. Defaults to `nil`.
    ///   - availableDateInterval: The available dates to show in the calendar. Only months/weeks that contains dates inside this interval will be shown in the calendar.
    ///   - formatter: The formatter to use when displaying the selected slot. Defaults to `DateAndSlotFormatter`
    ///   - placeholder: The placeholder to show
    ///   - validator: The object to use for validating the value.
    ///   - keyPath: The data object key path the field value should be taken from
    /// - Returns: A new `GenericForm.Field` configured to show a date and time-slot user interface. Useful for selecting appointments.
    static func dateAndSlot(id: FieldID,
                            title: String?,
                            availableSlotsClosure: @escaping (Date) -> CalendarSlotsDisplayable,
                            shouldDisableDate: ((Date) -> Bool)? = nil,
                            availableDateInterval: DateInterval,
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
                ReadTextFormField(fieldID: id, title: title, value: formatter.string(for: subject.value[keyPath: keyPath]))
            } else {
                DateAndSlotFormField(fieldID: id,
                                     title: title,
                                     subject: subject,
                                     availableSlotsClosure: availableSlotsClosure,
                                     shouldDisableDate: shouldDisableDate,
                                     titleForValue: { formatter.string(for: $0) ?? placeholder ?? Labels.defaultPlaceholder },
                                     availableDateInterval: availableDateInterval,
                                     validator: validator,
                                     keyPath: keyPath,
                                     actionHandler: actionHandler,
                                     error: error)
            }
        }
    }
}

private struct DateAndSlotFormField<Object>: View {

    private let fieldID: FieldID
    private let title: String?
    private let subject: CurrentValueSubject<Object, Never>
    private let availableSlotsClosure: (Date) -> CalendarSlotsDisplayable
    private let shouldDisableDate: ((Date) -> Bool)?
    private let titleForValue: (DateAndSlot?) -> String
    private let availableDateInterval: DateInterval
    private let validator: Validation<DateAndSlot?>?
    private let keyPath: WritableKeyPath<Object, DateAndSlot?>
    private let actionHandler: (ActionType) -> Void
    @Binding private var error: GenericForm.FieldError?
    @State private var selection: DateAndSlot?

    @Environment(\.isEnabled) private var isEnabled
    @Environment(\.isLoading) private var isLoading

    init(fieldID: FieldID,
         title: String?,
         subject: CurrentValueSubject<Object, Never>,
         availableSlotsClosure: @escaping (Date) -> CalendarSlotsDisplayable,
         shouldDisableDate: ((Date) -> Bool)? = nil,
         titleForValue: @escaping (DateAndSlot?) -> String,
         availableDateInterval: DateInterval,
         validator: Validation<DateAndSlot?>?,
         keyPath: WritableKeyPath<Object, DateAndSlot?>,
         actionHandler: @escaping (ActionType) -> Void,
         error: Binding<GenericForm.FieldError?>) {
        self.fieldID = fieldID
        self.title = title
        self.subject = subject
        self.titleForValue = titleForValue
        self.availableSlotsClosure = availableSlotsClosure
        self.shouldDisableDate = shouldDisableDate
        self.availableDateInterval = availableDateInterval
        self.validator = validator
        self.keyPath = keyPath
        self.actionHandler = actionHandler
        self._error = error
    }

    var body: some View {
        FormField(title: self.title,
                  showRequiredIndicator: self.validator?.showIndicator ?? false,
                  state: FormFieldState(error: self.error,
                                        value: self.selection,
                                        isEnabled: self.isEnabled),
                  message: self.error?.message) {
            FormTypePicklist(title: self.error?.titleOverride ?? self.titleForValue(self.selection),
                             trailing: {
                if self.isLoading {
                    SpinnerView().unredacted()
                } else if let error {
                    MaisonKitImage(source: error.icon ?? .styledImage(identifier: "icon-right"))
                } else if self.selection != nil {
                    Button(icon: .styledImage(identifier: "icon-clear"),
                           action: {
                        self.selection = nil
                    })
                } else {
                    MaisonKitImage(source: .styledImage(identifier: "icon-right"))
                }
            })
            .redacted(self.isLoading)
            .padding(.horizontal, 10)
            .onTapGesture {
                self.presentScene()
            }
            .overlayAction(self.error?.action)
            .accessibilityIdentifier(self.fieldID)
        }.onReceive(self.subject) { object in
            self.selection = object[keyPath: self.keyPath]
        }.onChange(of: self.selection, perform: { newValue in
            self.subject.value[keyPath: self.keyPath] = newValue
            guard let validator else { return }
            let isValid = validator.closure(newValue)
            self.error = isValid ? nil : GenericForm.FieldError(fieldID: self.fieldID,
                                                                variant: .error,
                                                                message: validator.errorMessage,
                                                                blocksNextPage: true)
        })
    }

    private func presentScene() {
        self.actionHandler(.sceneProvider(sceneFactory: { actionTypeHandler in
            let scene = CalendarAndSlotsScene(
                selectedDateAndSlot: self.selection,
                pageTitle: self.title ?? "",
                getAvailableSlots: self.availableSlotsClosure,
                shouldDisableDate: self.shouldDisableDate,
                availableDateInterval: self.availableDateInterval,
                onDismiss: { controllerToDismiss in
                    actionTypeHandler.onDone?(controllerToDismiss)
                },
                onDone: { selection, controllerToDismiss in
                    self.selection = selection
                    actionTypeHandler.onDone?(controllerToDismiss)
                })
            return AnyScene(scene: scene)
        }, preferredPresentationStyle: .modal))
    }
}

public extension Validation where T == DateAndSlot? {

    private static let requiredErrorMessage = MKLocalizedString("generic-form.validation.date-and-slot.error.message",
                                                                comment: "The message to show when a field that is required has no value")
    /// Date and slot selection field required validation
    static let required = Validation(closure: { item in return item != nil },
                                     showIndicator: true,
                                     errorMessage: requiredErrorMessage)
}
