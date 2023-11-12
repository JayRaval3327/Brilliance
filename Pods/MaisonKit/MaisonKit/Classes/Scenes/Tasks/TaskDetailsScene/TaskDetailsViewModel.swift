//  Copyright © 2023 LVMH. All rights reserved.

import Combine
import Biodag

final class TaskDetailsViewModel: ObservableObject {

    private let taskID: String

    @Published private(set) var displayable: ResultState<TaskDetailsDisplayable, ErrorDisplayable> = .waiting

    @Inject private var adapter: TasksAdapter
    private var cancellables = Set<AnyCancellable>()

    init(taskID: String) {
        self.taskID = taskID
    }

    func fetchTask() {
        self.adapter.getTaskDetails(taskID: self.taskID)
            .handleEvents(receiveSubscription: { [weak self] _ in
                self?.displayable = .loading(nil)
            })
            .map(ResultState.fromResult)
            .catch { return Just(.failed(ErrorDisplayable($0))) }
            .assign(to: &self.$displayable)
    }

    func completeTask() {
        print("Task completed")
    }

    func closeTask() {
        print("Task closed")
    }
}
