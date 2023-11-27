//  Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import MaisonKitUI

struct TaskDetailsView: View {

    private enum Labels {
        static let detailsFieldTitle = MKLocalizedString("task-details.field.details.title",
                                                         comment: "The title of the details field in the task details scene")
        static let notesFieldTitle = MKLocalizedString("task-details.field.notes.title",
                                                       comment: "The title of the notes field in the task details scene")
        static let notesFieldPlaceholder = MKLocalizedString("task-details.field.notes.placeholder",
                                                             comment: "The placeholder of the notes field in the task details scene")
        static let close = MKLocalizedString("task-details.button.close.title",
                                             comment: "The title of close task button in the task details scene")
        static let complete = MKLocalizedString("task-details.button.complete.title",
                                                comment: "The title of complete task button in the task details scene")
        static let closed = MKLocalizedString("task-details.button.closed.title",
                                              comment: "The title of the disabled button informing that the task is closed")
        static let completed = MKLocalizedString("task-details.button.completed.title",
                                                 comment: "The title of the disabled button informing that the task is completed")
    }

    @ObservedObject private var viewModel: TaskDetailsViewModel

    init(viewModel: TaskDetailsViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        ResultStateViewBuilder(result: self.viewModel.displayable)
            .setLoadingView {
                self.buildMain(task: TaskDetailsDisplayable.loading)
            }.setErroredAction(ButtonData(label: GeneralErrorLabel.retryButtonTitle,
                                          icon: "icon-retry",
                                          action: self.viewModel.fetchTask))
            .buildContent(self.buildMain)
            .accessibilityIdentifier("task_details_screen")
    }

    private func buildMain(task: TaskDetailsDisplayable) -> some View {
        ScrollView {
            VStack(spacing: 16) {
                HeadingFeature(icon: task.categoryIcon,
                               title: task.categoryTitle,
                               subtitle: task.headingSubtitle,
                               info: task.headingInfo)
                FormGroup {
                    VStack(spacing: 0) {
                        FormField(title: Labels.detailsFieldTitle, showDivider: task.customField != nil) {
                            FormTypeValue(title: task.details)
                                .padding(.horizontal, 8)
                        }
                        if let customField = task.customField {
                            customField.fieldCreation(self.viewModel.handleActionType)
                                .eraseToAnyView()
                        }
                    }
                }
                FormGroup {
                    FormField(title: Labels.notesFieldTitle, showDivider: false) {
                        FormTypeText(value: self.$viewModel.note,
                                     multiline: true,
                                     placeholder: Labels.notesFieldPlaceholder,
                                     icon: nil)
                        .padding(.horizontal, 8)
                        .accessibilityIdentifier("task_details_note")
                    }
                }
            }
            .padding()
        }
        .resignKeyboardOnTapGesture()
        .withFloatingActionView {
            VStack {
                self.buildActions(taskStatus: task.taskStatus)
                Info(infoValue: task.bottomMessage)
            }
        }
    }

    @ViewBuilder
    private func buildActions(taskStatus: TaskStatus) -> some View {
        VStack(alignment: .center, spacing: 10) {
            if taskStatus.isOngoing {
                HStack(spacing: 10) {
                    Button(title: Labels.close,
                           isLoading: self.viewModel.loading == .close,
                           expandHorizontally: true,
                           action: self.viewModel.closeTask)
                    .buttonStyle(.secondary)
                    Button(title: Labels.complete,
                           isLoading: self.viewModel.loading == .complete,
                           expandHorizontally: true,
                           action: self.viewModel.completeTask)
                    .buttonStyle(.primary)
                }
            } else if taskStatus.isArchived {
                Button(title: taskStatus.isCompleted ? Labels.completed : Labels.closed,
                       expandHorizontally: true,
                       action: {})
                .buttonStyle(.primary)
                .disabled(true)
            }
        }.padding()
    }
}

private extension TaskDetailsDisplayable {
    static var loading: TaskDetailsDisplayable {
        TaskDetailsDisplayable(id: UUID().uuidString,
                               date: Date(),
                               categoryIcon: .styledImage(identifier: "icon-cart"),
                               categoryTitle: "Inventory",
                               taskStatus: .ongoing(status: nil),
                               details: "Very long text bVery long text bVery long text bVery long text b",
                               note: "the note of the Task")
    }
}
