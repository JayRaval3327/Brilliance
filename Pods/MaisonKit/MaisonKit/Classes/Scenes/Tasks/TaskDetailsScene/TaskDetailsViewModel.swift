//  Copyright © 2023 LVMH. All rights reserved.

import Combine
import Biodag
import MaisonKitUI
import SwiftUI

final class TaskDetailsViewModel: GenericForm.ViewModel<AnyFormData> {
    private let taskID: String
    private let router: TaskDetailsRouter

    @Published private(set) var loading: TaskStatusUpdate?
    /// While the task is closed or completed it can be reopened for specific amount of time.
    @Published private(set) var canReopen = false
    /// Used in the TaskDetailsView to handle floating action buttons informations
    @Published private(set) var taskActionsDisplayable: TaskActionsDisplayable?

    @Inject private var adapter: TasksAdapter
    private var cancellables = Set<AnyCancellable>()
    private var noteCancellable: AnyCancellable?
    private var reopenTimer: Timer?

    private enum Constants {
        static let formFieldKeyDetail = "detail"
        static let formFieldKeyLink = "link"
        static let formFieldKeyNote = "note"
        static let pageID = "taskDetails"
    }

    private enum Labels {
        static let detailsFieldTitle = MKLocalizedString("task-details.field.details.title",
                                                         comment: "The title of the details field in the task details scene")
        static let notesFieldTitle = MKLocalizedString("task-details.field.notes.title",
                                                       comment: "The title of the notes field in the task details scene")
        static let notesFieldPlaceholder = MKLocalizedString("task-details.field.notes.placeholder",
                                                             comment: "The placeholder of the notes field in the task details scene")
    }

    struct TaskActionsDisplayable: Equatable {
        var taskStatus: TaskStatus
        var bottomMessage: String
    }

    init(taskID: String, router: TaskDetailsRouter) {
        self.taskID = taskID
        self.router = router

        let data = AnyFormData(data: [:])
        super.init(data: CurrentValueSubject(data),
                   isReadOnly: false,
                   router: router)
    }

    func fetchTask() {
        self.adapter.getTaskDetails(taskID: self.taskID)
            .handleEvents(receiveSubscription: { [weak self] _ in
                guard let self else { return }
                self.page = .loading(self.loadingPage())
            })
            .sink(receiveCompletion: { [weak self] completion in
                guard let self else { return }
                switch completion {
                case .failure(let error):
                    self.page = .failed(ErrorDisplayable(error))
                case .finished:
                    break
                }
            }, receiveValue: { [weak self] displayable in
                guard let self else { return }
                switch displayable {
                case .success(let displayable):
                    self.noteCancellable?.cancel()
                    self.updatePage(with: displayable)
                    self.taskActionsDisplayable = TaskActionsDisplayable(taskStatus: displayable.taskStatus,
                                                                         bottomMessage: displayable.bottomMessage)
                    self.subscribeToNoteFieldUpdates()
                case .failure(let error):
                    self.page = .failed(error)
                }
            }).store(in: &self.cancellables)
    }

    private func updatePage(with displayable: TaskDetailsDisplayable) {
        self.canReopen = displayable.canReopen
        if displayable.canReopen, let timeToReopen = displayable.timeToReopen {
            self.reopenTimer = Timer.scheduledTimer(withTimeInterval: timeToReopen, repeats: false, block: { [weak self] _ in
                self?.canReopen = false
            })
        }
        self.data.send(AnyFormData(data: [Constants.formFieldKeyDetail: displayable.details,
                                          Constants.formFieldKeyNote: displayable.note ?? ""]))
        let customField = displayable.customField?.fieldCreation(self.handleActionType(action:))
        self.page = .found(GenericForm.Page(id: Constants.pageID,
                                            heading: { HeadingFeature(icon: displayable.categoryIcon,
                                                                      title: displayable.categoryTitle,
                                                                      subtitle: displayable.headingSubtitle,
                                                                      info: displayable.headingInfo) },
                                            sections: self.buildSections(customField: customField?.eraseToAnyView())))
    }

    private func subscribeToNoteFieldUpdates() {
        self.noteCancellable = self.data.compactMap { $0.getData(forKey: Constants.formFieldKeyNote) }
            // drop the first update and removing duplicates is necessary since it removes the initial
            // setup of the var as well as the doubled updates of the var by the FormTypeText
            .removeDuplicates()
            .dropFirst(1)
            .debounce(for: .seconds(1), scheduler: DispatchQueue.main)
            .flatMap { [adapter, taskID] text in
                adapter.updateTaskNote(taskID: taskID, text: text)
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
        self.reopenTimer?.invalidate()
        self.reopenTimer = nil
        self.updateTaskStatus(status: .open)
    }

    private func updateTaskStatus(status: TaskStatusUpdate) {
        self.loading = status
        self.adapter.updateTaskStatus(taskID: self.taskID, status: status)
            .sink { completion in
                if case .failure(let error) = completion {
                    ToastView.show(text: error.localizedDescription, style: .error)
                }
                self.loading = nil
            } receiveValue: { [weak self] in
                self?.canReopen = false
            }
            .store(in: &self.cancellables)
    }
}

private extension TaskDetailsViewModel {

    private func buildSections<CustomField: View>(customField: CustomField?) -> [GenericForm.Section<AnyFormData>] {
        return [
            GenericForm.Section(fields: [
                GenericForm.Field(id: Constants.formFieldKeyDetail, makeBody: { subject, _, _, _ in
                    ReadTextFormField(fieldID: Constants.formFieldKeyDetail, title: Labels.detailsFieldTitle, value: subject.value.getData(forKey: Constants.formFieldKeyDetail))
                }),
                customField.map { customField in
                    GenericForm.Field(id: Constants.formFieldKeyLink, makeBody: { _, _, _, _ in
                        customField
                    })
                }
            ].compactMap {$0}),
            GenericForm.Section(fields: [
                .textArea(id: Constants.formFieldKeyNote,
                          title: Labels.notesFieldTitle,
                          placeHolder: Labels.notesFieldPlaceholder,
                          shouldEnableAutocorrect: false,
                          keyPath: \AnyFormData[dynamicMember: Constants.formFieldKeyNote])
            ])
        ]
    }

    private func loadingPage() -> GenericForm.Page<AnyFormData> {
        let sections = self.buildSections(customField: ReadTextFormField(fieldID: "custom-field-id",
                                                                         title: "Field title",
                                                                         value: "Loading"))
        return GenericForm.Page<AnyFormData>(id: Constants.pageID,
                                             heading: { HeadingFeature(icon: .system(name: "star"),
                                                                       title: "_Note details",
                                                                       subtitle: "_due date on:",
                                                                       info: nil) },
                                             sections: sections)
    }
}
