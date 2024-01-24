// Copyright © 2020 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

@available(*, deprecated, message: "Deprecated on version 0.22.0. `FormView` has been deprecated in favor of `GenericFormView`. Use Generic Form instead.")
struct FormView {
    // TODO: Delete when we delete `OrderOptionsView`
    enum StyleType {
        case normal
        case compact
    }
}
