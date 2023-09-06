//  Copyright © 2023 LVMH. All rights reserved.

import Combine

/// The view model to handle selections
final class StandardSelectionListViewModel: ObservableObject {

    @Published var items: [SelectionListItem] = []
    let selectionMode: SelectionMode
    let title: String
    let doneButtonTitle: String
    private let _onDone: (Set<String>) -> Void
    let onDismiss: (() -> Void)?
    let shouldShowToolbar: Bool
    let isRequired: Bool
    let stylistHostingPath: String?

    /// These two bindings make the decision on whether we are `.single` or `.multiple`
    /// selection. When using one of the initializers that takes one of these as parameters, the
    /// selection style is set up.
    @Published var selectedItems: Set<String> = Set()
    @Published var selectedItem: String?
    @Published var isValidSelection: Bool = true
    @Published var totalItems: ResultState<String, ErrorDisplayable> = .waiting

    private var cancellables = Set<AnyCancellable>()

    /// Creates a new `StandardSelectionListViewModel`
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
    init(items: [SelectionListItem],
         selection: Set<String> = [],
         selectionMode: SelectionMode,
         title: String,
         onDismiss: (() -> Void)? = nil,
         doneButtonTitle: String,
         onDone: @escaping (Set<String>) -> Void,
         shouldShowToolbar: Bool = false,
         isRequired: Bool = false,
         stylistHostingPath: String? = nil) {
        self.items = items
        self.selectionMode = selectionMode
        self.title = title
        self.onDismiss = onDismiss
        self.doneButtonTitle = doneButtonTitle
        if selectionMode == .multiple {
            self.selectedItems = selection
            self.selectedItem = nil
        } else {
            self.selectedItems = []
            self.selectedItem = selection.first
        }
        self._onDone = onDone
        self.shouldShowToolbar = shouldShowToolbar
        self.isRequired = isRequired
        self.stylistHostingPath = stylistHostingPath
        self.setupValidationSubscription()
    }
    /// Creates a new `StandardSelectionListViewModel`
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
    init(dataSource: SelectionListDataSource,
         selectionMode: SelectionMode,
         title: String,
         onDismiss: (() -> Void)? = nil,
         doneButtonTitle: String,
         onDone: @escaping (Set<String>) -> Void,
         shouldShowToolbar: Bool = false,
         isRequired: Bool = false,
         stylistHostingPath: String? = nil) {
        self.selectionMode = selectionMode
        self.title = title
        self.onDismiss = onDismiss
        self.doneButtonTitle = doneButtonTitle
        self._onDone = onDone
        self.shouldShowToolbar = shouldShowToolbar
        self.isRequired = isRequired
        self.stylistHostingPath = stylistHostingPath
        self.items = dataSource.items

        self.setupDataSourceSubscription(dataSource: dataSource)
        self.setupValidationSubscription()
    }

    // Calls the completion handler to pass the selected items.
    func onDone() {
        let selectedItems = self.selectionMode == .multiple
        ? self.selectedItems
        : Set([self.selectedItem].compactMap {$0})
        self._onDone(selectedItems)
    }

    private func setupValidationSubscription() {
        Publishers.CombineLatest(self.$selectedItems, self.$selectedItem).map { (selectedItems, selectedItem) -> Bool in
            if !self.isRequired {
                return true
            }
            switch self.selectionMode {
            case .multiple:
                return selectedItems.count > 0
            case .single:
                return selectedItem != nil
            }
        }
        .weakAssign(to: \.isValidSelection, on: self)
        .store(in: &self.cancellables)
    }

    private func setupDataSourceSubscription(dataSource: SelectionListDataSource) {
        dataSource.totalItemsPublisher?.assign(to: &self.$totalItems)
        dataSource.selectionPublisher
            .removeDuplicates()
            .sink { selection in
                if self.selectionMode == .multiple {
                    self.selectedItems = selection
                } else {
                    self.selectedItem = selection.first
                }
            }.store(in: &self.cancellables)
        if self.selectionMode == .multiple {
            self.$selectedItems
                .removeDuplicates()
                .receive(on: DispatchQueue.main)
                .sink { newSelection in
                    dataSource.onSelectionChange(selection: newSelection)
                }.store(in: &self.cancellables)
        } else {
            self.$selectedItem
                .removeDuplicates()
                .receive(on: DispatchQueue.main)
                .sink { newSelection in
                    dataSource.onSelectionChange(selection: newSelection.map { [$0] } ?? [])
                }.store(in: &self.cancellables)
        }
    }
}
