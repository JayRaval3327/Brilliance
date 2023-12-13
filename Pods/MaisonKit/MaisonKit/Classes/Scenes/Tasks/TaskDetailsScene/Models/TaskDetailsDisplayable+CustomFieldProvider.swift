// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import MaisonKitUI

public extension TaskDetailsDisplayable {

    /// A custom field object to use in the task details scene
    struct CustomFieldProvider {
        /// A closure to create the field view.
        public let fieldCreation: (@escaping ActionTypeClosure) -> any View

        /// Creates a new instance of `TaskDetailsDisplayable.CustomFieldProvider`
        /// - Parameter fieldCreation: A closure to create the field view.
        public init(fieldCreation: (@escaping (@escaping ActionTypeClosure) -> any View)) {
            self.fieldCreation = fieldCreation
        }
    }

    /// The data for the link field in task details scene
    struct LinkField {

        /// The field title to present
        public let title: String
        /// The field action to present
        public let actionTitle: String
        /// The action type to perfom when tapping the field
        public let actionType: ActionType

        /// Creates a new instance of `TaskDetailsDisplayable.LinkField`
        /// - Parameters:
        ///   - title: The field title to present
        ///   - actionTitle: The field action to present
        ///   - actionType: The action type to perfom when tapping the field
        public init(title: String, actionTitle: String, actionType: ActionType) {
            self.title = title
            self.actionTitle = actionTitle
            self.actionType = actionType
        }
    }
}

public extension TaskDetailsDisplayable.CustomFieldProvider {

    private enum Labels {
        static let clientFieldTitle = MKLocalizedString("task-details.field.client.title",
                                                        comment: "The title of the client field in the task details scene")
    }

    /// A static method for creating the client field for the task details scene
    /// - Parameter client: The client information to be presented in the field
    /// - Returns: a new `TaskDetailsDisplayable.CustomFieldProvider` representing the client field
    static func client(_ client: MemberRowDisplayable) -> Self {
        let actionType = ActionType.routeDescriptorProvider(routeDescriptorFactory: { _ in
            Client360RouteDescriptor(clientID: client.id)
        }, preferredPresentationStyle: .push)

        return Self { actionTypeClosure in
            FormField(title: Labels.clientFieldTitle, showDivider: false) {
                FormTypeClientInline(showSelectionOption: false,
                                     title: client.title,
                                     leadingViews: client.tags.map { $0.makeView() },
                                     info: client.subtitles.map { InfoData(label: $0.label, value: $0.value) },
                                     trailingIcon: .styledImage(identifier: "icon-right"),
                                     onTap: {
                    actionTypeClosure(actionType)
                })
                .padding(.horizontal, 8)
            }
        }
    }

    /// A static method for creating a link field for the task details scene
    /// - Parameter linkField: The link information to be presented in the field
    /// - Returns: a new `TaskDetailsDisplayable.CustomFieldProvider` representing the link field
    static func link(_ linkField: TaskDetailsDisplayable.LinkField) -> Self {
        return Self { actionTypeClosure in
            FormField(title: linkField.title, showDivider: false) {
                FormTypeLink(title: linkField.actionTitle,
                             icon: .styledImage(identifier: "icon-launch"),
                             onTap: {
                    actionTypeClosure(linkField.actionType)
                })
                .padding(.horizontal, 8)
            }
        }
    }
}
