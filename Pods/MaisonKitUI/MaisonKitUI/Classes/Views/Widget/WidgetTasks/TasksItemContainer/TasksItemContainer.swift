// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI

public struct TaskItemContainer: View {

    private let taskItems: [TaskItemData]
    private let onItemTapped: (TaskItemData.ID) -> Void
    /// Create  new `TaskItemContainer`
    /// - Parameter taskItems: list of data to be displayed as tasks.
    /// - Parameter onItemTapped: closure returns the id of selected task.
    public init(taskItems: [TaskItemData], onItemTapped: @escaping (TaskItemData.ID) -> Void) {
        self.taskItems = taskItems
        self.onItemTapped = onItemTapped
    }

    public var body: some View {
        StylableGroup("widget-tasks") {
            VStack(spacing: 0) {
                ForEach(taskItems, id: \.id) { item in
                    Button {
                        self.onItemTapped(item.id)
                    } label: {
                        WidgetTaskItem(leadingIcon: item.leadingIcon,
                                       title: item.title,
                                       dateInfo: item.dateInfo,
                                       clientInfo: item.clientInfo)
                    }
                }
            }
            .style("background")
        }
    }
}
#if DEBUG
struct TaskItemContainer_Previews: PreviewProvider {
    static var previews: some View {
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
        .environmentObject(Stylist.create())
    }
}
#endif
