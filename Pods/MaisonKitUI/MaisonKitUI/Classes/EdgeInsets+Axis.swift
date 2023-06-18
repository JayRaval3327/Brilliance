// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI

extension EdgeInsets {

    /// create a new `EdgeInsets` specifying only horizontal and vertical element for objects whose leading + trailing and top + bottom are both equivalent.
    /// - Parameters:
    ///   - vertical: Defines top and bottom edges simulaneously.
    ///   - horizontal: Defines leading and trailing edges simulaneously.
    public init(vertical: CGFloat, horizontal: CGFloat) {
        self.init(top: vertical, leading: horizontal, bottom: vertical, trailing: horizontal)
    }
}
