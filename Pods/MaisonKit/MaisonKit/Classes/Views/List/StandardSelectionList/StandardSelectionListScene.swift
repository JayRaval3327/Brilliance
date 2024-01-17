//  Copyright © 2023 LVMH. All rights reserved.
import Combine

///  Used to show the new design of the list selection.
public struct StandardSelectionListScene: Scene {

    /// The selection list binded datasource
    private let dataSource: SelectionListDataSource
    /// The selection mode, whether it's single or multiple selection.
    private let selectionMode: SelectionMode
    /// The title of the scene. Usually shown in the navigation bar.
    private let title: String
    /// Optional. A closure to invoke when the user wants to dismiss the presented scene.
    private let onDismiss: ((UIViewController) -> Void)?
    /// The title of the done button.
    private let doneButtonTitle: String
    /// A closure to invoke when the user wants to save the new selection.
    private let onDone: (UIViewController, Set<String>) -> Void
    /// Whether to show a bottom toolbar with a clear button or not.
    private let shouldShowToolbar: Bool
    /// Whether the selection is required or not.
    private let isRequired: Bool
    /// The path to the stylist
    private let stylistHostingPath: String?

    /// Creates a new `StandardSelectionListScene`
    /// - Parameters:
    ///   - dataSource: The data source is responsible for providing the items to be displayed in the selection view.
    ///   - selectionMode: The mode of selection, indicating whether multiple or single items can be selected.
    ///   - title: The title of the selection view.
    ///   - onDismiss: A closure to be executed when the selection view controller is dismissed. Defaults to `nil`.
    ///   - doneButtonTitle: The title of the button used to indicate the completion of the selection process.
    ///   - onDone: A closure that is invoked when the user completes the selection process. It receives a set of strings representing the selected items.
    ///   - shouldShowToolbar: A Boolean value indicating whether to show a toolbar at the bottom of the selection view controller. Defaults to `false`.
    ///   - isRequired: A Boolean value indicating whether the selection of at least one item is required. Defaults to `false`.
    ///   - stylistHostingPath: The path to the stylist. Defaults to `nil`.
    public init(dataSource: SelectionListDataSource,
                selectionMode: SelectionMode,
                title: String,
                onDismiss: ((UIViewController) -> Void)? = nil,
                doneButtonTitle: String,
                onDone: @escaping (UIViewController, Set<String>) -> Void,
                shouldShowToolbar: Bool = false,
                isRequired: Bool = false,
                stylistHostingPath: String? = nil) {
        self.dataSource = dataSource
        self.selectionMode = selectionMode
        self.title = title
        self.onDismiss = onDismiss
        self.doneButtonTitle = doneButtonTitle
        self.onDone = onDone
        self.shouldShowToolbar = shouldShowToolbar
        self.isRequired = isRequired
        self.stylistHostingPath = stylistHostingPath
    }

    /// Creates a new `StandardSelectionListScene`
    /// - Parameters:
    ///   - items: An array of `SelectionListItem` representing the items to be displayed in the selection view.
    ///   - selection: A set of strings representing the initially selected items. Defaults to an empty set.
    ///   - selectionMode: The mode of selection, indicating whether multiple or single items can be selected.
    ///   - title: The title of the selection view.
    ///   - onDismiss: A closure to be executed when the selection view controller is dismissed. Defaults to `nil`.
    ///   - doneButtonTitle: The title of the button used to indicate the completion of the selection process.
    ///   - onDone: A closure that is invoked when the user completes the selection process. It receives a set of strings representing the selected items.
    ///   - shouldShowToolbar: A Boolean value indicating whether to show a toolbar at the bottom of the selection view controller. Defaults to `false`.
    ///   - isRequired: A Boolean value indicating whether the selection of at least one item is required. Defaults to `false`.
    ///   - stylistHostingPath: The path to the stylist. Defaults to `nil`.
    public init(items: [SelectionListItem],
                selection: Set<String> = [],
                selectionMode: SelectionMode,
                title: String,
                onDismiss: ((UIViewController) -> Void)? = nil,
                doneButtonTitle: String,
                onDone: @escaping (UIViewController, Set<String>) -> Void,
                shouldShowToolbar: Bool = false,
                isRequired: Bool = false,
                stylistHostingPath: String? = nil) {
        self.dataSource = DefaultSelectionListDataSource(items: items,
                                                         selectionPublisher: Just(selection).eraseToAnyPublisher(),
                                                         totalItemsPublisher: nil)
        self.selectionMode = selectionMode
        self.title = title
        self.onDismiss = onDismiss
        self.doneButtonTitle = doneButtonTitle
        self.onDone = onDone
        self.shouldShowToolbar = shouldShowToolbar
        self.isRequired = isRequired
        self.stylistHostingPath = stylistHostingPath
    }

    public func createViewController() -> StandardSelectionListViewController {
        return StandardSelectionListViewController()
    }

    public func configure(controller: StandardSelectionListViewController,
                          using factory: SceneFactory) {
        let viewModel = StandardSelectionListViewModel(
            dataSource: self.dataSource,
            selectionMode: self.selectionMode,
            title: self.title,
            onDismiss: self.onDismiss.map { onDismissFunc in { [weak controller] in
                guard let controller else { return }
                onDismissFunc(controller)
            }},
            doneButtonTitle: self.doneButtonTitle,
            onDone: { [weak controller] criteria in
                guard let controller else { return }
                self.onDone(controller, criteria)
            },
            shouldShowToolbar: self.shouldShowToolbar,
            isRequired: self.isRequired,
            stylistHostingPath: self.stylistHostingPath)
        controller.viewModel = viewModel
    }
}

public extension StandardSelectionListScene {

    /// Creates a new `StandardSelectionListScene` for single selection.
    /// - Parameters:
    ///   - items: An array of `SelectionListItem` representing the items to be displayed in the selection view.
    ///   - selection: A set of strings representing the initially selected items. Defaults to an empty set.
    ///   - title: The title of the selection view.
    ///   - onDismiss: A closure to be executed when the selection view controller is dismissed. Defaults to `nil`.
    ///   - doneButtonTitle: The title of the button used to indicate the completion of the selection process.
    ///   - onDone: A closure that is invoked when the user completes the selection process. It receives a set of strings representing the selected items.
    ///   - shouldShowToolbar: A Boolean value indicating whether to show a toolbar at the bottom of the selection view controller. Defaults to `false`.
    ///   - isRequired: A Boolean value indicating whether the selection of at least one item is required. Defaults to `false`.
    ///   - stylistHostingPath: The path to the stylist. Defaults to `nil`.
    /// - Returns: A `StandardSelectionListScene` for single selection.
    static func singleSelectionListScene(items: [SelectionListItem],
                                         selection: String?,
                                         title: String,
                                         onDismiss: ((UIViewController) -> Void)? = nil,
                                         doneButtonTitle: String,
                                         onDone: @escaping (UIViewController, String?) -> Void,
                                         shouldShowToolbar: Bool = false,
                                         isRequired: Bool = false,
                                         stylistHostingPath: String? = nil) -> Self {
        Self.init(items: items,
                  selection: selection.map { [$0] } ?? [],
                  selectionMode: .single,
                  title: title,
                  onDismiss: onDismiss,
                  doneButtonTitle: doneButtonTitle,
                  onDone: { controller, selection in
            onDone(controller, selection.first)
        },
                  shouldShowToolbar: shouldShowToolbar,
                  isRequired: isRequired,
                  stylistHostingPath: stylistHostingPath)
    }

    /// Creates a new `StandardSelectionListScene` for multiple selection.
    /// - Parameters:
    ///   - items: An array of `SelectionListItem` representing the items to be displayed in the selection view.
    ///   - selection: A set of strings representing the initially selected items. Defaults to an empty set.
    ///   - title: The title of the selection view.
    ///   - onDismiss: A closure to be executed when the selection view controller is dismissed. Defaults to `nil`.
    ///   - doneButtonTitle: The title of the button used to indicate the completion of the selection process.
    ///   - onDone: A closure that is invoked when the user completes the selection process. It receives a set of strings representing the selected items.
    ///   - shouldShowToolbar: A Boolean value indicating whether to show a toolbar at the bottom of the selection view controller. Defaults to `false`.
    ///   - isRequired: A Boolean value indicating whether the selection of at least one item is required. Defaults to `false`.
    ///   - stylistHostingPath: The path to the stylist. Defaults to `nil`.
    /// - Returns: A `StandardSelectionListScene` for multiple selection.
    static func multipleSelectionlistScene(items: [SelectionListItem],
                                           selection: Set<String> = [],
                                           title: String,
                                           onDismiss: ((UIViewController) -> Void)? = nil,
                                           doneButtonTitle: String,
                                           onDone: @escaping (UIViewController, Set<String>) -> Void,
                                           shouldShowToolbar: Bool = false,
                                           isRequired: Bool = false,
                                           stylistHostingPath: String? = nil) -> Self {
        Self.init(items: items,
                  selection: selection,
                  selectionMode: .multiple,
                  title: title,
                  onDismiss: onDismiss,
                  doneButtonTitle: doneButtonTitle,
                  onDone: onDone,
                  shouldShowToolbar: shouldShowToolbar,
                  isRequired: isRequired,
                  stylistHostingPath: stylistHostingPath)
    }
}
