// Copyright © 2023 LVMH. All rights reserved.

import Foundation

public extension Grant {
    /// A grant to allow a user to start a virtual consultation
    static let canStartVirtualConsultation = Grant("maisonkit.virtual-consulatation.can.start",
                                                   description: "A grant to allow a user to start avirtual consultation.")

}
