// Copyright © 2023 LVMH. All rights reserved.

import Foundation

public protocol TaskDetailsRouter: ActionScenePresenterRouter { }

final class DefaultTaskDetailsRouter: Router<TaskDetailsViewController>, TaskDetailsRouter, DefaultActionScenePresenterRouter { }
