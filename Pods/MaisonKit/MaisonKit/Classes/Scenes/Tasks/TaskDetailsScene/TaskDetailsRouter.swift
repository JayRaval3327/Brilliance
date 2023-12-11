// Copyright © 2023 LVMH. All rights reserved.

import Foundation

public protocol TaskDetailsRouter: GenericFormRouter { }

final class DefaultTaskDetailsRouter: Router<TaskDetailsViewController>, TaskDetailsRouter, DefaultGenericFormPresenterRouter { }
