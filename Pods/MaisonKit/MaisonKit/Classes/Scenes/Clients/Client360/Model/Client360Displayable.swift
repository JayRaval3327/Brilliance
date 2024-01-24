// Copyright © 2020 LVMH. All rights reserved.

import Foundation
import MaisonKitUI
import SwiftUI

/// The main displayable for Client360 data
public struct Client360Displayable { }

extension Client360Displayable {
    /// A model used to give meaning to each of the tags displayed in the header
    public struct HeaderTag: Hashable {
        /// The text to display in the tag
        public let title: String
        /// The type of tag this is. Options are `.primary` or `.secondary`
        public let variant: Variant

        /// Creates a new `HeaderTag`
        /// - Parameters:
        ///   - title: The text to display in the tag
        ///   - variant: The type of tag this is. Options are `.primary` or `.secondary`
        public init(title: String, variant: Variant = .primary) {
            self.title = title
            self.variant = variant
        }
    }
}

extension Client360Displayable.HeaderTag {
    /// Tags can have either a primary or secondary variant
    public enum Variant {
        /// A primary tag
        case primary
        /// A secondary tag
        case secondary
    }
}

extension Client360Displayable {

    /// Model used for holding and displaying all header information
    public struct Header {

        /// The client's ID
        let clientId: String?
        /// The client's name
        let clientName: String
        /// The client's local name
        let clientLocalName: String?
        /// A set of tags to show for the client. This is usually indicators like for example whether the client is a VIP.
        let tags: [TagFactory]
        /// The object that holds the additional information with it's alignment.
        let additionalInfoFactory: AdditionalInformationFactory

        /// Creates a new Header to be used in the timeline part in Client360 screen
        /// - Parameters:
        ///   - clientId: The client's ID to present
        ///   - clientName: The client's name
        ///   - clientLocalName: The client's local name. In some localities, such as Japan, the client might have a Local Name that can be useful to display for the CA.
        ///   - segments: The array of segments a user belongs to
        ///   - additionalInformation: The array of additional information the client has
        ///   - isMyCustomer: A boolean indicating whether this customer is a the customer of the currently-logged-in customer advisor
        public init(clientId: String? = nil,
                    clientName: String,
                    clientLocalName: String? = nil,
                    segments: [Client360Displayable.HeaderTag] = [],
                    additionalInformation: [TypedField] = [],
                    isMyCustomer: Bool = false) {
            self.clientId = clientId
            self.clientName = clientName
            self.clientLocalName = clientLocalName?.isEmpty == true ? nil : clientLocalName
            self.additionalInfoFactory = AdditionalInformationFactory(additionalInfos: additionalInformation)
            var tags = segments.map {
                switch $0.variant {
                case .primary:
                    return TagFactory(title: $0.title, style: .primary)
                case .secondary:
                    return TagFactory(title: $0.title, style: .secondary)
                }
            }
            if isMyCustomer {
                tags.append(TagFactory(makeView: { Tag.mine }))
            }
            self.tags = tags
        }
        /// Creates a new Header to be used in the timeline part in Client360 screen
        /// - Parameters:
        ///   - clientId: The client's ID to present
        ///   - clientName: The client's name
        ///   - clientLocalName: The client's local name. In some localities, such as Japan, the client might have a Local Name that can be useful to display for the CA.
        ///   - tags: A set of tags to show for the client. This is usually indicators like for example whether the client is a VIP.
        ///   - additionalInformation: The array of additional information the client has
        public init(clientId: String? = nil,
                    clientName: String,
                    clientLocalName: String? = nil,
                    tags: [TagFactory] = [],
                    additionalInformation: [TypedField] = []) {
            self.clientId = clientId
            self.clientName = clientName
            self.clientLocalName = clientLocalName?.isEmpty == true ? nil : clientLocalName
            self.tags = tags
            self.additionalInfoFactory = AdditionalInformationFactory(additionalInfos: additionalInformation)
        }
        /// Creates a new Header to be used in the timeline part in Client360 screen
        /// - Parameters:
        ///   - clientId: The client's ID to present
        ///   - clientName: The client's name
        ///   - clientLocalName: The client's local name. In some localities, such as Japan, the client might have a Local Name that can be useful to display for the CA.
        ///   - tags: A set of tags to show for the client. This is usually indicators like for example whether the client is a VIP.
        ///   - additionalInfoFactory: The object that holds the additional information with it's alignment.
        public init(clientId: String? = nil,
                    clientName: String,
                    clientLocalName: String? = nil,
                    tags: [TagFactory] = [],
                    additionalInfoFactory: AdditionalInformationFactory) {
            self.clientId = clientId
            self.clientName = clientName
            self.clientLocalName = clientLocalName?.isEmpty == true ? nil : clientLocalName
            self.tags = tags
            self.additionalInfoFactory = additionalInfoFactory
        }
    }
}

extension Client360Displayable {

    // swiftlint:disable line_length
    /// Model used for holding and displaying all notes associated to a client
    @available(*, deprecated, message: "Deprecated on version 0.32.0. `Client360Displayable.Notes` has been deprecated in favor the new form `page` and `data`. You should update your adapter to implement `getPreferences(clientID: String)` and return a form page.")
    public struct Notes {
    // swiftlint:enable line_length

        /// The array containing all the notes as `NoteDisplayable`
        let items: [NoteDisplayable]

        /// Creates a new Notes to be used in `Client360NotesAndPreferencesView`
        /// - Parameters:
        ///   - items: An array containing notes as `NoteDisplayable`
        public init(items: [NoteDisplayable] = []) {
            self.items = items
        }
    }
}

extension Client360Displayable {

    // swiftlint:disable line_length
    /// Model used for holding and displaying all preferences associated to a client
    @available(*, deprecated, message: "Deprecated on version 0.32.0. `Client360Displayable.Notes` has been deprecated in favor the new form `page` and `data`. You should update your adapter to implement `getPreferences(clientID: String)` and return a form page.")
    public struct Preferences {
    // swiftlint:enable line_length

        /// The array containing all the preferences as `TypedField`
        let items: [TypedField]

        /// Creates a new Preferences to be used in `Client360NotesAndPreferencesView`
        /// - Parameters:
        ///   - items: An array containing preferences as `TypedField`
        public init(items: [TypedField] = []) {
            self.items = items
        }
    }
}

extension Client360Displayable {

    /// Model used for holding and displaying detailed informations of the client
    public struct Details {

        /// The form to display on the client details
        public let page: GenericForm.Page<AnyFormData>
        /// The data displayed on the form attached to this displayable
        public let data: AnyFormData

        /// List of various detailed sections regarding the client
        @available(*, deprecated, message: "Deprecated on version 0.32.0. `Client360Displayable.Details.sections` has been deprecated in favor the new form `page` and `data`.")
        public let sections: [FormTypedFieldSection]

        /// Creates a new Details to be used in `Client360DetailsView`
        /// - Parameters:
        ///   - items: List of various detailed sections regarding the client
        public init(items: [FormTypedFieldSection] = []) {
            self.sections = items

            let typesFields = items.flatMap { $0.fields }
            self.data = AnyFormData(data: typesFields.reduce([String: Any](), { acc, next in
                var acc = acc
                acc[next.id] = next.value.toString()
                return acc
            }))

            self.page = .init(id: "page", sections: items.map {
                return GenericForm.Section(title: $0.title, fields: $0.fields)
            })
        }

        /// Creates a new Details to be used in `Client360DetailsView`
        /// Creates a new `PBLCopyLinkFormDisplayable`
        /// - Parameters:
        ///   - page: The form to display on the client details
        ///   - data: The data displayed on the form attached to this displayable
        public init(page: GenericForm.Page<AnyFormData>, data: AnyFormData) {
            self.page = page
            self.data = data
            self.sections = []
        }
    }
}

private extension GenericForm.Section<AnyFormData> {

    init(title: String? = nil, fields: [TypedField]) {
        self.init(title: title,
                  fields: fields.map {
            if $0.isCopyable {
                return GenericForm.Field<AnyFormData>.copyValue(id: $0.id,
                                                                title: $0.title,
                                                                keyPath: \.[dynamicMember: $0.id])
            } else {
                return GenericForm.Field<AnyFormData>.text(id: $0.id,
                                                           title: $0.title,
                                                           keyPath: \.[dynamicMember: $0.id])
            }
        })
    }
}
