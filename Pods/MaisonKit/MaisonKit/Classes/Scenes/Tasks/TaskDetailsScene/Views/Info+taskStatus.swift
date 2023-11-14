// Copyright © 2023 LVMH. All rights reserved.

import MaisonKitUI

extension Info {

    private enum Labels {
        static let completedTitle = MKLocalizedString("task-details.completed-status.title",
                                                      comment: "The status title for completed task in the task details scene")
        static let closedTitle = MKLocalizedString("task-details.closed-status.title",
                                                   comment: "The status title for closed task in the task details scene")
    }

    static var completedTask: Info {
        Info(icon: .styledImage(identifier: "icon-success"),
             value: Labels.completedTitle,
             variant: .success)
    }

    static var closedTask: Info {
        Info(icon: .styledImage(identifier: "icon-fail"),
             value: Labels.closedTitle,
             variant: .error)
    }
}
