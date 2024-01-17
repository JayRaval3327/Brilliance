// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

public struct TaskRow: View {

    private let leadingIcon: ImageSource
    private let title: String
    private let leadingView: (any View)?
    private let info: [InfoData]
    private let trailingViews: [any View]?
    private let trailingIcon: ImageSource?
    private let variant: TaskRowVariant?

    /// Creates new `TaskRow`
    /// - Parameters:
    ///   - leadingIcon: The icon will describe the task
    ///   - title: The title of the task
    ///   - leadingView: The view will be displayed after the title it can be `Tag.mine` for example.
    ///   - info: The information about the task
    ///   - trailingViews: The view(s) will be added at the trailing edge. It's recommended to  be `Tag`s but you can add `any View`.
    ///   - trailingIcon: The icon will be displayed in the trailing of the view
    ///   - variant: A variant to show the different states of the task.
    public init(leadingIcon: ImageSource,
                title: String,
                leadingView: (any View)? = nil,
                info: [InfoData],
                trailingViews: [any View]? = nil,
                trailingIcon: ImageSource? = nil,
                variant: TaskRowVariant? = nil) {
        self.leadingIcon = leadingIcon
        self.title = title
        self.leadingView = leadingView
        self.info = info
        self.trailingViews = trailingViews
        self.trailingIcon = trailingIcon
        self.variant = variant
    }

    public var body: some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(for: "task-row", variant: self.variant)) {
            HStack(alignment: .top, spacing: 5) {
                MaisonKitImage(source: leadingIcon)
                    .frame(width: 20, height: 20)
                VStack(alignment: .leading, spacing: 4) {
                    self.buildTitleLine()
                    self.buildInfo()
                }
            }
            .padding(12)
            .style("background")
        }
        .accessibilityIdentifier("task_row")
    }

    private func buildTitleLine() -> some View {
        HStack(alignment: .firstTextBaseline, spacing: 5) {
            Text.title(self.title)
                .lineLimit(nil)
                .fixedSize(horizontal: false, vertical: true)
            if let leadingView {
                leadingView
                    .eraseToAnyView()
                    .alignmentGuide(.firstTextBaseline) { $0.height / 1.3 }
            }
            Spacer()
            if let trailingViews {
                ForEach(0..<trailingViews.count, id: \.self) { index in
                    trailingViews[index]
                        .eraseToAnyView()
                        .alignmentGuide(.firstTextBaseline) { $0.height / 1.3 }
                }
            }
            if let trailingIcon {
                MaisonKitImage(source: trailingIcon)
                    .frame(width: 20, height: 20)
                    .alignmentGuide(.firstTextBaseline) { $0.height / 1.3 }
            }
        }
    }

    private func buildInfo() -> some View {
        VStack(alignment: .leading, spacing: 3) {
            ForEach(self.info) { data in
                switch data.style {
                case .icon(let icon):
                    Info(icon: icon,
                         value: data.value,
                         variant: data.variant,
                         alignment: .trailing)
                case .label(let label):
                    Info(label: label,
                         value: data.value,
                         variant: data.variant,
                         alignment: .trailing)
                case .none:
                    Info(infoValue: data.value, variant: data.variant)
                }
            }
        }
    }
}

#if DEBUG
struct TaskRow_Previews: PreviewProvider {
    static var previews: some View {
        VStack {
            TaskRow(leadingIcon: .system(name: "star"),
                    title: "Title",
                    leadingView: Tag(title: "first"),
                    info: [.init(label: "Due: ", value: "Today", variant: .warning),
                           .init(label: "Client: ", value: "client name")],
                    trailingViews: [Tag(title: "first"),
                                    Tag(title: "Second").tagStyle(.tertiary)],
                    trailingIcon: .system(name: "star"),
                    variant: .selected)
            TaskRow(leadingIcon: .system(name: "star"),
                    title: "Title with too long subject",
                    leadingView: Tag.mine,
                    info: [.init(label: "Due: ", value: "Today", variant: .warning),
                           .init(label: "Client: ", value: "client name")],
                    trailingViews: [Tag(title: "first"),
                                    Tag(title: "Second").tagStyle(.tertiary)],
                    trailingIcon: .system(name: "star"),
                    variant: .completed)
            TaskRow(leadingIcon: .system(name: "star"),
                    title: "Title with too long subject",
                    info: [.init(label: "Due: ", value: "Today", variant: .warning),
                           .init(label: "Client: ", value: "client name")],
                    variant: .completed)
        }
        .padding()
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
