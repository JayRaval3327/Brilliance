// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

struct TaskRowView: View {

    private enum Labels {
        static let dueDateTitle = MKLocalizedString("tasks.task-row.due-date.title",
                                                    comment: "The due date title for task row in the tasks scene")
        static let clientTitle = MKLocalizedString("tasks.task-row.client.title",
                                                   comment: "The client title for task row in the tasks scene")
    }

    private let dueDate: Date
    private let icon: StylistIdentifier
    private let title: String
    private let client: String?

    init(dueDate: Date,
         icon: StylistIdentifier,
         title: String,
         client: String?) {
        self.dueDate = dueDate
        self.icon = icon
        self.title = title
        self.client = client
    }

    private var date: String {
        self.dueDate.toString()
    }

    var body: some View {
        StylableGroup("task-row") {
            HStack {
                MaisonKitImage(source: .styledImage(identifier: self.icon))
                    .frame(width: 20, height: 20)
                VStack(alignment: .leading) {
                    Text(self.title)
                        .style("title")
                    HStack {
                        Text(Labels.dueDateTitle)
                        Text(self.date)
                    }
                    if let client {
                        HStack {
                            Text(Labels.clientTitle)
                            Text(client)
                        }
                    }
                }
                Spacer()
            }
            .style("background")
        }
    }
}
