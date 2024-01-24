// Copyright © 2021 LVMH. All rights reserved.

import Foundation

public extension SelectionListScene {

    /// The scene for sort selection, implemented by `SelectionListScene`.
    /// - Parameters:
    ///   - items: The sort items
    ///   - selection: The default sort selection to start with
    ///   - title: The sort page title
    ///   - onDismiss: A closure to invoke when this model represents is dismissed without saving the changes. Defaults to `nil`.
    ///   - doneButtonTitle: The title of the done button
    ///   - onDone: A closure to invoke when the user has finished and wants to apply the newly selected item to sort by
    /// - Returns: a new `SelectionListScene` configured for sorting the given `SortItem`s.
    @available(*, deprecated,
               renamed: "StandardSelectionListScene.sortSelectionListScene",
               message: "Deprecated in version 0.32.0. Use StandardSelectionListScene.sortSelectionListScene instead. StandardSelectionListScene use the new form design.")
    static func sortSelectionListScene(items: [SortItem],
                                       selection: String?,
                                       title: String,
                                       onDismiss: ((UIViewController) -> Void)? = nil,
                                       doneButtonTitle: String,
                                       onDone: @escaping (UIViewController, String?) -> Void) -> SelectionListScene {
        return Self.singleSelectionListScene(items: items.map { SelectionListItem(id: $0.id, title: $0.title) },
                                             selection: selection,
                                             title: title,
                                             onDismiss: onDismiss,
                                             doneButtonTitle: doneButtonTitle,
                                             onDone: onDone,
                                             shouldShowToolbar: false)
    }
}

public extension StandardSelectionListScene {

    /// The scene for sort selection, implemented by `SelectionListScene`.
    /// - Parameters:
    ///   - items: The sort items
    ///   - selection: The default sort selection to start with
    ///   - title: The sort page title
    ///   - onDismiss: A closure to invoke when this model represents is dismissed without saving the changes. Defaults to `nil`.
    ///   - doneButtonTitle: The title of the done button
    ///   - onDone: A closure to invoke when the user has finished and wants to apply the newly selected item to sort by
    ///   - stylistHostingPath: The path to the stylist. Defaults to `nil`.
    /// - Returns: a new `SelectionListScene` configured for sorting the given `SortItem`s.
    static func sortSelectionListScene(items: [SortItem],
                                       selection: String?,
                                       title: String,
                                       onDismiss: ((UIViewController) -> Void)? = nil,
                                       doneButtonTitle: String,
                                       onDone: @escaping (UIViewController, String?) -> Void,
                                       stylistHostingPath: String? = nil) -> StandardSelectionListScene {
        return Self.singleSelectionListScene(items: items.map { SelectionListItem(id: $0.id,
                                                                                  title: $0.title,
                                                                                  subtitle: $0.subtitle,
                                                                                  image: nil) },
                                             selection: selection,
                                             title: title,
                                             onDismiss: onDismiss,
                                             doneButtonTitle: doneButtonTitle,
                                             onDone: onDone,
                                             shouldShowToolbar: false,
                                             stylistHostingPath: stylistHostingPath)
    }
}
