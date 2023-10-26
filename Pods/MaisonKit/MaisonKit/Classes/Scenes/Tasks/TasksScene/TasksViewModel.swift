//  Copyright © 2023 LVMH. All rights reserved.

import Combine
import Biodag

struct TasksSection: Identifiable {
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
        static let overdueSectionTitle = MKLocalizedString("tasks.ongoing.section.overdue.title",
                                                           comment: "The section title for overdue tasks in the tasks scene")
        static let todaySectionTitle = MKLocalizedString("tasks.ongoing.section.today.title",
                                                         comment: "The section title for today tasks in the tasks scene")
        static let tomorrowSectionTitle = MKLocalizedString("tasks.ongoing.section.tomorrow.title",
                                                            comment: "The section title for tomorrow tasks in the tasks scene")
        static let upcomingSectionTitle = MKLocalizedString("tasks.ongoing.section.upcoming.title",
                                                            comment: "The section title for upcoming tasks in the tasks scene")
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
        self.adapter.getAllTasks()
            .handleEvents(receiveSubscription: { [weak self] _ in
                self?.ongoingTasks = .loading(nil)
                self?.archivedTasks = .loading(nil)
                self?.selectedTabTasks = .loading(nil)
                self?.ongoingNextCursor = nil
                self?.archivedNextCursor = nil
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
        let publisher = self.adapter.getAllTasks()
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
        case .success(let displayable):
            self.ongoingTasks = .found(self.getOngoingTasks(tasks: displayable.ongoingTasks.tasks))
            self.archivedTasks = .found(self.getArchivedTasks(tasks: displayable.archivedTasks.tasks))
            self.ongoingNextCursor = result.value?.ongoingTasks.nextCursor
            self.archivedNextCursor = result.value?.archivedTasks.nextCursor
        }
        self.setSelectedTabTasks(tabID: self.selectedTabID)
    }

    private func getMoreTasks(for tab: TasksTabType, nextCursor: String) {
        self.adapter.getMoreTasks(tab: tab, cursor: nextCursor)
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
        let overdueID = "overdue"
        let todayID = "today"
        let tomorrowID = "tomorrow"
        let upcomingID = "upcoming"

        var overdueTasks: [TaskRowDisplayable] = loadMore ? (self.ongoingTasks.value?.first { $0.id == overdueID }?.tasks ?? []) : []
        var todayTasks: [TaskRowDisplayable] = loadMore ? (self.ongoingTasks.value?.first { $0.id == todayID }?.tasks ?? []) : []
        var tomorrowTasks: [TaskRowDisplayable] = loadMore ? (self.ongoingTasks.value?.first { $0.id == tomorrowID }?.tasks ?? []) : []
        var upcomingTasks: [TaskRowDisplayable] = loadMore ? (self.ongoingTasks.value?.first { $0.id == upcomingID }?.tasks ?? []) : []

        tasks.forEach { task in
            if Calendar.current.isDateInToday(task.date) {
                todayTasks.append(task)
            } else if Calendar.current.isDateInTomorrow(task.date) {
                tomorrowTasks.append(task)
            } else if task.date < Date() {
                overdueTasks.append(task)
            } else {
                upcomingTasks.append(task)
            }
        }

        return [
            .init(id: overdueID, title: Labels.overdueSectionTitle, tasks: overdueTasks),
            .init(id: todayID, title: Labels.todaySectionTitle, tasks: todayTasks),
            .init(id: tomorrowID, title: Labels.tomorrowSectionTitle, tasks: tomorrowTasks),
            .init(id: upcomingID, title: Labels.upcomingSectionTitle, tasks: upcomingTasks)
        ].filter { !$0.tasks.isEmpty }
    }

    func getArchivedTasks(tasks: [TaskRowDisplayable], loadMore: Bool = false) -> [TasksSection] {
        let previosTasks = loadMore ? (self.archivedTasks.value?.first?.tasks ?? []) : []
        return [TasksSection(id: "", title: nil, tasks: previosTasks + tasks)].filter { !$0.tasks.isEmpty }
    }

}
