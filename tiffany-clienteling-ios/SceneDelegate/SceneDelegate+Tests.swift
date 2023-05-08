// Copyright © 2021 LVMH. All rights reserved.

import Foundation

/// Convenience method to check if we are running tests so the app doesn't start the whole UI
func isRunningTests() -> Bool {
    return ProcessInfo.processInfo.environment["isRunningTests"] == "YES"
}
