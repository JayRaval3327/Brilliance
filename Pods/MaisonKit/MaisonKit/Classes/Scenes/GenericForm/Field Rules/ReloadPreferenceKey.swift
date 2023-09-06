// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI

struct ReloadPreferenceKey: PreferenceKey {

    static var defaultValue: Set<FieldID> = []

    static func reduce(value: inout Set<FieldID>, nextValue: () -> Set<FieldID>) {
        let next = nextValue()
        if value.isSuperset(of: next) {
            return
        }

        value = value.union(nextValue())
    }
}
