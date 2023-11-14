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
                                             comment: "The placeholder of the notes field in the task details scene")
        static let complete = MKLocalizedString("task-details.button.complete.title",
                                                comment: "The placeholder of the notes field in the task details scene")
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
    }

    private func buildMain(task: TaskDetailsDisplayable) -> some View {
        ScrollView {
            VStack(spacing: 16) {
                HeadingFeature(icon: task.categoryIcon,
                               title: task.categoryTitle,
                               subtitle: task.headingSubtitle,
                               info: task.headingInfo)
                FormGroup {
                    FormField(title: Labels.detailsFieldTitle) {
                        FormTypeValue(title: task.details)
                            .padding(.horizontal, 8)
                    }
                }
                FormGroup {
                    FormField(title: Labels.notesFieldTitle) {
                        FormTypeText(value: .constant(""),
                                     multiline: true,
                                     placeholder: Labels.notesFieldPlaceholder,
                                     icon: nil)
                        .padding(.horizontal, 8)
                    }
                }
            }
            .padding()
        }
        .withFloatingActionView {
            // TODO: Use `MaisonKitUI.Fab` component after creating it
            VStack(alignment: .center, spacing: 8) {
                if task.taskStatus.isOngoing {
                    HStack(spacing: 10) {
                        Button(title: Labels.close,
                               expandHorizontally: true,
                               action: self.viewModel.closeTask)
                        .buttonStyle(.secondary)
                        Button(title: Labels.complete,
                               expandHorizontally: true,
                               action: self.viewModel.completeTask)
                        .buttonStyle(.primary)
                    }
                }
                Text(task.bottomMessage)
            }.padding()
        }
    }
}

private extension TaskDetailsDisplayable {
    static var loading: TaskDetailsDisplayable {
        TaskDetailsDisplayable(id: UUID().uuidString,
                               date: Date(),
                               categoryIcon: .styledImage(identifier: "icon-cart"),
                               categoryTitle: "Inventory",
                               taskStatus: .ongoing(status: nil),
                               details: "Very long text bVery long text bVery long text bVery long text b")
    }
}
