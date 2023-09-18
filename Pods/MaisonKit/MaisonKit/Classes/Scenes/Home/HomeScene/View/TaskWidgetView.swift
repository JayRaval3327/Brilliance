// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import MaisonKitUI
import StylableSwiftUI

/// The score representation for tasks completion.
public struct TaskScore {
    /// The value given to this NPS by the client.
    public let value: Int
    /// The maximum available value for the survey.
    public let maximumValue: Int
    /// An identifier to use to style the progress view according to the value.
    public let identifierVariant: String?

    /// Creates a new `NPSScore`.
    /// - Parameters:
    ///   - value: The value given to this NPS by the client.
    ///   - maximumValue: The maximum available value for the survey.
    ///   - identifierVariant: An identifier to use to style the progress view according to the value.
    public init(value: Int, maximumValue: Int, identifierVariant: String? = nil) {
        self.value = value
        self.maximumValue = maximumValue
        self.identifierVariant = identifierVariant
    }
}

/// A Task Widget Builder
public struct TaskWidgetDisplayable: WidgetDisplayable {
    private let data: TaskWidget
    private let topButtonAction: ActionType
    private let didTapTask: (TaskWidget.Item.ID, _ didTapCheckBox: Bool) -> ActionType
    private let performAction: (ActionType) -> Void

    public init(data: TaskWidget,
                topButtonAction: ActionType,
                performAction: @escaping (ActionType) -> Void,
                didTapTask: @escaping (TaskWidget.Item.ID, _: Bool) -> ActionType) {
        self.data = data
        self.performAction = performAction
        self.topButtonAction = topButtonAction
        self.didTapTask = didTapTask
    }

    public func buildWidget() -> some View {
        TaskWidgetView(widget: self.data) {
            self.performAction(self.topButtonAction)
        } didTapTask: { id, didTapCheckBox in
            self.performAction(self.didTapTask(id, didTapCheckBox))
        }
    }
}

public struct TaskWidget {
    /// A Task Item
    public struct Item: Identifiable {
        public let id: String
        public let title: String
        public let subtitle: String
        public let isCompleted: Bool
        /// Creates a new `TaskWidget.Item`
        /// - Parameters:
        ///   - id: The item's id.
        ///   - title: The item's title.
        ///   - subtitle: The task's subtitle
        ///   - isCompleted: whether task is completed
        public init(id: String, title: String, subtitle: String, isCompleted: Bool) {
            self.id = id
            self.title = title
            self.subtitle = subtitle
            self.isCompleted = isCompleted
        }
    }

    public let title: String
    public let subtitle: String?
    public let description: String?
    public let score: TaskScore
    public let items: [Item]

    /// Creates a new `TaskWidget`
    /// - Parameters:
    ///   - title: The title of the widget
    ///   - subtitle: The subtitle of the widget
    ///   - description: The description of the widget
    ///   - score: The score to present on the progress bar
    ///   - items: a list of task items.
    public init(title: String, subtitle: String?, description: String?, score: TaskScore, items: [Item]) {
        self.title = title
        self.subtitle = subtitle
        self.description = description
        self.score = score
        self.items = items
    }
}

public struct TaskWidgetView: View {
    private let widget: TaskWidget
    private let didTapTopButton: () -> Void
    private let didTapTask: (TaskWidget.Item.ID, _ didTapCheckBox: Bool) -> Void

    /// Creates a new `TaskWidgetView`
    /// - Parameter widget: the task widget
    /// - Parameter didTapTopButton: closure to invoke when the top button gets tapped
    /// - Parameter didTapTask: closure to invoke with the task identifier in the payload when the task gets tapped
    public init(widget: TaskWidget, didTapTopButton: @escaping () -> Void, didTapTask: @escaping (TaskWidget.Item.ID, _ didTapCheckBox: Bool) -> Void) {
        self.widget = widget
        self.didTapTopButton = didTapTopButton
        self.didTapTask = didTapTask
    }

    public var body: some View {
        StylableGroup(self.stylistGroup) {
            VStack(alignment: .leading) {
                HStack(alignment: .bottom) {
                    Text.title(self.widget.title)
                    self.buildSubtitle()
                    Spacer()
                    self.buildButton()
                }
                self.buildDescription()
                Progress(maximumScore: self.widget.score.maximumValue,
                         score: self.widget.score.value)
                self.buildAllTasks()
            }
            .padding()
            .style("background")
        }
    }

    private func buildButton() -> some View {
        TertiaryButton(buttonData: ButtonData(label: "Tertiary",
                                              icon: "icon-add",
                                              action: self.didTapTopButton))
    }

    private var stylistGroup: String {
        return StylistIdentifier.buildFullIdentifier(for: "widget", variant: "tasks")
    }

    @ViewBuilder
    private func buildSubtitle() -> some View {
        if let subtitle = self.widget.subtitle {
            Text.subtitle(subtitle)
        }
    }

    @ViewBuilder
    private func buildDescription() -> some View {
        StylableGroup("info") {
            HStack {
                if let description = self.widget.description {
                    Text.title(description)
                }
            }
        }
    }

    @ViewBuilder
    private func buildAllTasks() -> some View {
        ForEach(self.widget.items) { item in
            HStack {
                self.createCheckbox(for: item)
                VStack(alignment: .leading) {
                    Text.title(item.title)
                    Text.body(item.subtitle)
                }
                .stackWithAccessory(editMode: .inactive)
            }
            .styleAsListRow(variant: "task", includeDivider: true)
            .onTapGesture {
                self.didTapTask(item.id, false)
            }
        }
    }

    @ViewBuilder
    func createCheckbox(for item: TaskWidget.Item) -> some View {
        FormTypeSelect(title: "", isSelected: item.isCompleted, color: .black, onTap: {
            self.didTapTask(item.id, true)
        })
            .formTypeSelectStyle(.iconOnly)
            .frame(width: 20)
    }
}

extension FormTypeSelectStyle where Self == IconOnlySelectStyle {
    static var iconOnly: Self { return IconOnlySelectStyle() }
}

struct IconOnlySelectStyle: FormTypeSelectStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.selectIcon
            .frame(alignment: .leading)
    }
}
