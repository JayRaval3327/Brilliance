//  Copyright © 2023 LVMH. All rights reserved.

import Combine
import Biodag

final class HomeViewModel: ObservableObject {

    @Published private(set) var result = ResultState<HomeDisplayable, ErrorDisplayable>.waiting
    @Published private(set) var title: String?

    @Inject private var homeAdapter: HomeAdapter
    @Published private(set) var availableNavigationRightBarActions: [NavigationBarAction] = []
    @Published private(set) var availableNavigationLeftBarActions: [NavigationBarAction] = []
    private let router: HomeRouter
    private var cancellables = Set<AnyCancellable>()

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
        self.result = .loading(nil)
        self.homeAdapter.getWidgets(actionPerformer: { [weak self] in
            self?.handleActionType(action: $0)
        }, cancellableProvider: { [weak self] in
            guard let self else { return }
            $0.store(in: &self.cancellables)
        })
        .catch { Just(.failure(ErrorDisplayable($0))).eraseToAnyPublisher() }
        .map { .fromResult(result: $0) }
        .assign(to: &self.$result)
        self.fetchNavigationActions()
    }

    @MainActor
    func refreshHomeItems() async {
        let publisher = self.homeAdapter.getWidgets(actionPerformer: { [weak self] in
            self?.handleActionType(action: $0)
        }, cancellableProvider: { [weak self] in
            guard let self else { return }
            $0.store(in: &self.cancellables)
        })
        self.result = await .fromAsyncPublisher(publisher)
    }
}

extension HomeViewModel: ActionHandlerViewModel {
    var actionHandlingRouter: ActionScenePresenterRouter {
        return self.router
    }
}
