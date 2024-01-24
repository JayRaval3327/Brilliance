// Copyright © 2024 LVMH. All rights reserved.
import Combine
import Biodag

/// A view model class responsible for managing data and actions related to the landing page.
open class LandingPageViewModel: ObservableObject {
    /// The current result state of the landing page data.
    @Published private(set) var result = ResultState<LandingPageDisplayable, ErrorDisplayable>.waiting
    /// The title associated with the landing page
    @Published private(set) var title: String?
    /// The available navigation actions for the right side of the navigation bar.
    @Published private(set) var availableNavigationRightBarActions: [NavigationBarAction] = []
    /// The available navigation actions for the left side of the navigation bar.
    @Published private(set) var availableNavigationLeftBarActions: [NavigationBarAction] = []
    /// A flag indicating whether data is currently being refreshed.
    @Published private(set) var isRefreshing: Bool = false
    /// An identifier associated with the landing page to fetch the specefic widgets.
    private let identifier: String?

    private var cancellables = Set<AnyCancellable>()
    private let router: ActionScenePresenterRouter
    private var task: Task<Void, Never>?
    @Inject var adapter: LandingPageAdapter

    /// Initializes a new instance of LandingPageViewModel.
    /// - Parameters:
    ///   - router: The router used for handling scene transitions and actions.
    ///   - identifier: An optional identifier associated with the landing page to fetch the specefic widgets.
    public init(router: ActionScenePresenterRouter,
                identifier: String?) {
        self.router = router
        self.identifier = identifier
        self.listenToTitleChanges()
    }

    /// Update the title when it changes.
    public func listenToTitleChanges() {
        self.$result
            .compactMap(\.value?.title)
            .assign(to: &self.$title)
    }

    /// Request the navigation actions
    public func fetchNavigationActions() {
        self.adapter.getLeadingNavigationActions(for: self.identifier)
            .assign(to: &self.$availableNavigationLeftBarActions)
        self.adapter.getTrailingNavigationActions(for: self.identifier)
            .assign(to: &self.$availableNavigationRightBarActions)
    }

    /// Fetch the widgets to be displayed.
    public func fetchItems() {
        self.result = .loading(nil)
        self.task = Task { @MainActor in
            let stream = self.buildWidgetsPublisher()
                .catch { Just(.failure(ErrorDisplayable($0))) }
                .values
            for await result in stream {
                if let result = result.value {
                    self.result = .found(result)
                } else {
                    self.result = .failed(ErrorDisplayable(localizedDescription: "error occured"))
                }
            }
        }
    }

    private func buildWidgetsPublisher() -> AnyPublisher<Result<LandingPageDisplayable, ErrorDisplayable>, Error> {
        let publisher = self.adapter.getWidgets(for: self.identifier,
                                                actionPerformer: { [weak self] in
            self?.handleActionType(action: $0)
        }, cancellableProvider: { [weak self] in
            guard let self else { return }
            $0.store(in: &self.cancellables)
        })
        return publisher
    }
}

extension LandingPageViewModel: ActionHandlerViewModel {
    var actionHandlingRouter: ActionScenePresenterRouter {
        return self.router
    }
}
