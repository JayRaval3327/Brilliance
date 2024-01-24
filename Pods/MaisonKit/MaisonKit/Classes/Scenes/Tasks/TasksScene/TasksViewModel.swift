//  Copyright © 2023 LVMH. All rights reserved.

import Combine
import Biodag

struct TasksSection: Identifiable, Equatable {
    static func == (lhs: TasksSection, rhs: TasksSection) -> Bool {
        return lhs.id == rhs.id
    }

    let id: String
    let title: String?
    let tasks: [TaskRowDisplayable]
}

final class TasksViewModel: ObservableObject {

    private enum Labels {
        static let ongoingTabTitle = MKLocalizedString("tasks.tabs.ongoing.title",
                                                       comment: "The ongoing tab title in the tasks scene")
        static let archiveTabTitle = MKLocalizedString("tasks.tabs.archive.title",
                                                       comment: "The archive tab title in the tasks scene")
    }

    let tabs: [Tab] = [
        Tab(id: TasksTabType.ongoing.rawValue, title: Labels.ongoingTabTitle, badge: nil),
        Tab(id: TasksTabType.archived.rawValue, title: Labels.archiveTabTitle, badge: nil)
    ]

    private let router: TasksRouter
    @Published var selectedTabID = TasksTabType.ongoing.rawValue
    @Published private(set) var selectedTabTasks: ResultState<[TasksSection], ErrorDisplayable> = .waiting

    private var ongoingTasks: ResultState<[TasksSection], ErrorDisplayable> = .waiting
    private var archivedTasks: ResultState<[TasksSection], ErrorDisplayable> = .waiting
    private var ongoingNextCursor: String?
    private var archivedNextCursor: String?

    @Published private(set) var filters: ResultState<[FilterData], ErrorDisplayable> = .waiting
    @Published private(set) var selectedFilters: SelectedFilters = [:]

    @Inject private var adapter: TasksAdapter
    private var cancellables = Set<AnyCancellable>()

    var didReachEndOfList: (() -> Void)? {
        if self.selectedTabID == TasksTabType.ongoing.rawValue, let ongoingNextCursor {
            return { self.getMoreTasks(for: .ongoing, nextCursor: ongoingNextCursor) }
        } else if self.selectedTabID == TasksTabType.archived.rawValue, let archivedNextCursor {
            return { self.getMoreTasks(for: .archived, nextCursor: archivedNextCursor) }
        }
        return nil
    }

    init(router: TasksRouter) {
        self.router = router

        self.$selectedTabID
            .sink { [weak self] tabID in
                self?.setSelectedTabTasks(tabID: tabID)
            }.store(in: &self.cancellables)
    }

    func fetchTasks() {
        self.adapter.getAllTasks(filters: self.selectedFilters)
            .handleEvents(receiveSubscription: { [weak self] _ in
                self?.ongoingTasks = .loading(nil)
                self?.archivedTasks = .loading(nil)
                self?.selectedTabTasks = .loading(nil)
                self?.ongoingNextCursor = nil
                self?.archivedNextCursor = nil
                self?.filters = .loading(nil)
            })
            .catch { error in
                return Just(.failure(ErrorDisplayable(error)))
            }
            .sink(receiveValue: { [weak self] result in
                self?.handleAdapterResult(result)
            }).store(in: &self.cancellables)
    }

    @MainActor
    func refreshData() async {
        let publisher = self.adapter.getAllTasks(filters: self.selectedFilters)
        let task = Task {
            return try await publisher.getResultAsync()
        }
        let result = await task.result.mapError { ErrorDisplayable($0) }
        self.handleAdapterResult(result)
    }

    private func handleAdapterResult(_ result: Result<TasksDisplayable, ErrorDisplayable>) {
        switch result {
        case .failure(let error):
            self.ongoingTasks = .failed(error)
            self.archivedTasks = .failed(error)
            self.filters = self.filters.value.map { .found($0) } ?? .failed(error)
        case .success(let displayable):
            self.ongoingTasks = .found(self.getOngoingTasks(tasks: displayable.ongoingTasks.tasks))
            self.archivedTasks = .found(self.getArchivedTasks(tasks: displayable.archivedTasks.tasks))
            self.ongoingNextCursor = result.value?.ongoingTasks.nextCursor
            self.archivedNextCursor = result.value?.archivedTasks.nextCursor
            self.filters = .found(displayable.filters)
            self.selectedFilters = displayable.selectedFilters
        }
        self.setSelectedTabTasks(tabID: self.selectedTabID)
    }

    private func getMoreTasks(for tab: TasksTabType, nextCursor: String) {
        self.adapter.getMoreTasks(tab: tab,
                                  cursor: nextCursor,
                                  filters: self.selectedFilters)
            .catch { error in
                return Just(.failure(ErrorDisplayable(error)))
            }
            .map(ResultState.fromResult)
            .sink(receiveValue: { [weak self] result in
                guard let self else { return }
                switch tab {
                case .ongoing:
                    self.ongoingTasks = result.map { self.getOngoingTasks(tasks: $0.tasks, loadMore: true) }
                    self.ongoingNextCursor = result.value?.nextCursor
                case .archived:
                    self.archivedTasks = result.map { self.getArchivedTasks(tasks: $0.tasks, loadMore: true) }
                    self.archivedNextCursor = result.value?.nextCursor
                }
                self.setSelectedTabTasks(tabID: self.selectedTabID)
            }).store(in: &self.cancellables)
    }

    private func setSelectedTabTasks(tabID: String) {
        if tabID == TasksTabType.ongoing.rawValue {
            self.selectedTabTasks = self.ongoingTasks
        } else {
            self.selectedTabTasks = self.archivedTasks
        }
    }

    private func getOngoingTasks(tasks: [TaskRowDisplayable], loadMore: Bool = false) -> [TasksSection] {
        var overdueTasks: [TaskRowDisplayable] = loadMore ? (self.ongoingTasks.value?.first { $0.id == "overdue" }?.tasks ?? []) : []
        var todayTasks: [TaskRowDisplayable] = loadMore ? (self.ongoingTasks.value?.first { $0.id == "today" }?.tasks ?? []) : []
        var tomorrowTasks: [TaskRowDisplayable] = loadMore ? (self.ongoingTasks.value?.first { $0.id == "tomorrow" }?.tasks ?? []) : []
        var upcomingTasks: [TaskRowDisplayable] = loadMore ? (self.ongoingTasks.value?.first { $0.id == "upcoming" }?.tasks ?? []) : []

        return OngoingTasks.getOngoingTasks(tasks: tasks,
                                            overdueTasks: &overdueTasks,
                                            todayTasks: &todayTasks,
                                            tomorrowTasks: &tomorrowTasks,
                                            upcomingTasks: &upcomingTasks,
                                            loadMore: loadMore)
    }

    func getArchivedTasks(tasks: [TaskRowDisplayable], loadMore: Bool = false) -> [TasksSection] {
        let previousTasks = loadMore ? (self.archivedTasks.value?.first?.tasks ?? []) : []
        return [TasksSection(id: "", title: nil, tasks: previousTasks + tasks)].filter { !$0.tasks.isEmpty }
    }

    func presentTaskDetails(taskID: String) {
        self.router.presentTaskDetails(taskID: taskID)
    }

    func presentFilters() {
        guard let filters = self.filters.value else { return }
        self.router.presentFilters(selectedFilters: self.selectedFilters,
                                   filters: filters,
                                   onDone: { [weak self] selectedFilters in
            self?.selectedFilters = selectedFilters
            self?.fetchTasks()
        })
    }
}
