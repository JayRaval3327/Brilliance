//  Copyright © 2023 LVMH. All rights reserved.

import Combine
import Biodag

final class HomeViewModel: ObservableObject {
    @Published private(set) var result = ResultState<HomeDisplayable, ErrorDisplayable>.waiting
    @Published private(set) var title: String?
    @Published private(set) var availableNavigationRightBarActions: [NavigationBarAction] = []
    @Published private(set) var availableNavigationLeftBarActions: [NavigationBarAction] = []
    @Published private(set) var isRefreshing: Bool = false
    @Inject private var homeAdapter: HomeAdapter
    private let router: HomeRouter
    private var cancellables = Set<AnyCancellable>()
    private var task: Task<Void, Never>?

    init(router: HomeRouter) {
        self.router = router
        self.listenToTitleChanges()
    }

    private func listenToTitleChanges() {
        self.$result
            .compactMap(\.value?.title)
            .assign(to: &self.$title)
    }

    private func fetchNavigationActions() {
        self.homeAdapter.getLeadingNavigationActions()
            .assign(to: &self.$availableNavigationLeftBarActions)
        self.homeAdapter.getTrailingNavigationActions()
            .assign(to: &self.$availableNavigationRightBarActions)
    }

    func fetchHomeItems() {
        self.task = Task { @MainActor in
            let stream = self.buildWidgetsPublisher()
                .handleEvents(receiveSubscription: { [weak self] _ in
                    self?.result = .loading(nil)
                })
                .catch { Just(.failure(ErrorDisplayable($0))) }
                .values
            for await result in stream {
                self.result = .fromResult(result: result)
            }
        }
        self.fetchNavigationActions()
    }

    @MainActor
    func refreshHomeItems() async {
        self.isRefreshing = true
        let publisher = self.buildWidgetsPublisher()
        self.result = await .fromAsyncPublisher(publisher)
        self.isRefreshing = false
    }

    private func buildWidgetsPublisher() -> AnyPublisher<Result<HomeDisplayable, ErrorDisplayable>, Error> {
        let publisher = self.homeAdapter.getWidgets(actionPerformer: { [weak self] in
            self?.handleActionType(action: $0)
        }, cancellableProvider: { [weak self] in
            guard let self else { return }
            $0.store(in: &self.cancellables)
        })
        return publisher
    }
}

extension HomeViewModel: ActionHandlerViewModel {
    var actionHandlingRouter: ActionScenePresenterRouter {
        return self.router
    }
}
