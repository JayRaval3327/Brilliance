// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import StylableSwiftUI
import SwiftUI
import MaisonKitUI

/// A built-in widget that presents news information
public struct NewsWidget: WidgetDisplayable {
    /// The title in the heading of the widget
    public let title: String
    /// handler for the widget data
    private let handler: WidgetDataHandler<[NewsWidgetItem]>
    /// Creates a new `NewsWidget`
    /// - Parameters:
    ///   - title: The title in the heading of the widget
    ///   - handler: handler for the widget data
    public init(title: String, handler: WidgetDataHandler<[NewsWidgetItem]>) {
        self.title = title
        self.handler = handler
    }

    public func buildWidget() -> some View {
        return NewsWidgetView(title: self.title, handler: self.handler)
    }
}
