//  Copyright © 2023 LVMH. All rights reserved.

import Combine
import Biodag
import MaisonKitUI

final class TaskDetailsViewModel: ObservableObject {
    private let taskID: String
    private let router: TaskDetailsRouter

    @Published private(set) var displayable: ResultState<TaskDetailsDisplayable, ErrorDisplayable> = .waiting
    @Published var loading: TaskStatusUpdate?
    /// While the task is closed or completed it can be reopened for specific amount of time.
    @Published public var canReopen = false
    @Published var note: String = ""

    @Inject private var adapter: TasksAdapter
    private var cancellables = Set<AnyCancellable>()
    private var noteCancellable: AnyCancellable?

    init(taskID: String, router: TaskDetailsRouter) {
        self.taskID = taskID
        self.router = router
    }

    func fetchTask() {
        self.adapter.getTaskDetails(taskID: self.taskID)
            .handleEvents(receiveSubscription: { [weak self] _ in
                self?.displayable = .loading(nil)
            })
            .map(ResultState.fromResult)

            .sink(receiveCompletion: { completion in
                switch completion {
                case .failure(let error):
                    ToastView.show(text: error.localizedDescription, style: .error)
                case .finished:
                    break
                }
            }, receiveValue: { [weak self] displayable in
                guard let self else { return }
                self.loading = nil
                self.displayable = displayable
                self.canReopen = displayable.value?.canReopen ?? false
                if let displayable = self.displayable.value, displayable.canReopen, let timeToReopen = displayable.timeToReopen {
                    DispatchQueue.main.asyncAfter(deadline: .now() + TimeInterval(timeToReopen)) {
                        self.canReopen = false
                    }
                }
                if let displayable = displayable.value {
                    if displayable.canReopen, let timeToReopen = displayable.timeToReopen {
                        // TODO: USE TIMER INSTEAD OF DISPATCHQUEUE
                        DispatchQueue.main.asyncAfter(deadline: .now() + TimeInterval(timeToReopen)) {
                            self.canReopen = false
                        }
                    }
                    self.note = displayable.note ?? ""
                    self.subscribeToNoteUpdates()
                }
            }).store(in: &self.cancellables)
    }

    private func subscribeToNoteUpdates() {
        self.noteCancellable = self.$note
            // drop the first update and removing duplicates is necessary since it removes the initial
            // setup of the var as well as the doubled updates of the var by the FormTypeText
            .removeDuplicates()
            .dropFirst(1)
            .debounce(for: .seconds(1), scheduler: DispatchQueue.main)
            .flatMap { text in
                self.adapter.updateTaskNote(taskID: self.taskID, text: text)
            }
            .sink { result in
                switch result {
                case .finished:
                    break
                case .failure(let error):
                    ToastView.show(text: error.localizedDescription, style: .error)
                }
            } receiveValue: { _ in }
    }

    func completeTask() {
        self.updateTaskStatus(status: .complete)
    }

    func closeTask() {
        self.updateTaskStatus(status: .close)
    }

    func reopenTask() {
        self.updateTaskStatus(status: .open)
    }

    private func updateTaskStatus(status: TaskStatusUpdate) {
        self.loading = status
        self.adapter.updateTaskStatus(taskID: taskID, status: status)
            .sink {completion in
                if case .failure(let error) = completion {
                    ToastView.show(text: error.localizedDescription, style: .error)
                }
            } receiveValue: { [weak self] in
                self?.canReopen = false
            }
            .store(in: &self.cancellables)
    }
}

extension TaskDetailsViewModel: ActionHandlerViewModel {
    var actionHandlingRouter: ActionScenePresenterRouter { return self.router }
}
