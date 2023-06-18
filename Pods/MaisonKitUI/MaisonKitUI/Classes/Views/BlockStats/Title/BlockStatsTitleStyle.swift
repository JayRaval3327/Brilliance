// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI

protocol BlockStatsTitleStyle {

    typealias Configuration = BlockStatsTitleStyleConfiguration

    associatedtype Body: View

    func makeBody(configuration: Self.Configuration) -> Self.Body
}
