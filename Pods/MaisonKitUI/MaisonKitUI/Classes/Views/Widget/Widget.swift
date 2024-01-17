// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// A view with a customisable header and a horizontally scrolling content
/// Usually used for displaying images or other content that has a limited length
public struct Widget<Header: View, Content: View>: View {

    private let header: Header?
    private let content: Content

    /// Creates a new `Widget` with the given `Header` and `Content` closures.
    /// - Parameters:
    ///   - header: A closure to create the view that will be used as a header for this widget
    ///   - content: A closure to create the view that will be used as the content for this widget.
    public init(@ViewBuilder header: () -> Header, @ViewBuilder content: () -> Content) {
        self.header = header()
        self.content = content()
    }

    public var body: some View {
        StylableGroup("widget") {
            VStack(spacing: 0) {
                self.header
                self.content
            }
            .style("background")
            .mask(alignment: .top, {
                Rectangle()
                    .offset(y: -1)
            })
        }
    }
}

public extension Widget where Header == Never {
    /// Creates a new `Widget` with an no header and a content closure
    /// - Parameters:
    ///   - content: A closure to create the view that will be used as the content for this Widget.
    init(@ViewBuilder content: () -> Content) {
        self.header = nil
        self.content = content()
    }
}

#if DEBUG
struct Widget_Previews: PreviewProvider {
    static var previews: some View {
        VStack {
            Divider(title: "Task widget without header.")
            Widget {
                TaskItemContainer(taskItems: [.init(id: "item 1",
                                                    leadingIcon: .styledImage(identifier: "icon-task"),
                                                    title: "Item",
                                                    dateInfo: .init(value: "(Overdue)", variant: .error),
                                                    clientInfo: .init(label: "label", value: "Value")),
                                              .init(id: "item 2",
                                                    leadingIcon: .styledImage(identifier: "icon-task"),
                                                    title: "Item",
                                                    dateInfo: .init(value: "(Todya)", variant: .warning),
                                                    clientInfo: .init(label: "label", value: "Value")),
                                              .init(id: "item 3",
                                                    leadingIcon: .styledImage(identifier: "icon-task"),
                                                    title: "Item",
                                                    dateInfo: .init(value: "(tomorrow)"),
                                                    clientInfo: .init(label: "label", value: "Value"))], onItemTapped: { id in
                    print(id)
                })
            }
            Divider(title: "Task widget with header.")
            Widget(header: { WidgetHeading(title: "title",
                                           subtitle: "subtitle",
                                           trailingView: {
                Button(title: "view all", action: {}).buttonStyle(.tertiary)
            })}, content: {
                TaskItemContainer(taskItems: [.init(id: "item 1",
                                                    leadingIcon: .styledImage(identifier: "icon-task"),
                                                    title: "Item",
                                                    dateInfo: .init(value: "(Overdue)", variant: .error),
                                                    clientInfo: .init(label: "label", value: "Value")),
                                              .init(id: "item 2",
                                                    leadingIcon: .styledImage(identifier: "icon-task"),
                                                    title: "Item",
                                                    dateInfo: .init(value: "(Todya)", variant: .warning),
                                                    clientInfo: .init(label: "label", value: "Value")),
                                              .init(id: "item 3",
                                                    leadingIcon: .styledImage(identifier: "icon-task"),
                                                    title: "Item",
                                                    dateInfo: .init(value: "(tomorrow)"),
                                                    clientInfo: .init(label: "label", value: "Value"))], onItemTapped: { id in
                    print(id)})}
            )
            Divider(title: "Empty task widget")
            Widget {
                WidgetHeading(title: "Empty widget") {
                    Button(title: "view all", action: {}).buttonStyle(.tertiary)
                }
            } content: {
                MessageView.widgetEmpty(image: .system(name: "icon-lrg-fail-connection"),
                                        title: "No item to display")
            }
        }
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
        .padding()
    }
}
#endif
