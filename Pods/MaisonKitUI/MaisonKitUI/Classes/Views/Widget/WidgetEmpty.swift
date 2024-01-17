// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

public extension MessageView {
    /// Creates a new `MessageView` for `widgetEmpty`
    /// - Parameters:
    ///   - image: Will be used to show an image at the top of the MessageView.
    ///   - title: Will be used as a main title in the MessageView.
    ///   - subtitle: `Optional`. Will be used as subtitle of the MessageView. Defaults to `nil`.
    ///   - buttons: The buttons to be added to the view. These buttons will be styled as `.tertiary`
    /// - Returns: A view wrapped in the `widget-empty` style
    @ViewBuilder static func widgetEmpty<T: View>(image: ImageSource,
                                                  title: String,
                                                  subtitle: String? = nil,
                                                  buttons: [T]) -> some View {
        StylableGroup("widget-empty") {
            Self.init(image: image,
                      title: title,
                      subtitle: subtitle,
                      buttons: buttons)
        }
        .padding(.vertical, 44)
        .padding(.horizontal, 34)
    }
    /// Creates a new `MessageView` for `widgetEmpty` without buttons.
    /// - Parameters:
    ///   - image: Will be used to show an image at the top of the MessageView.
    ///   - title: Will be used as a main title in the MessageView.
    ///   - subtitle: `Optional`. Will be used as subtitle of the MessageView. Defaults to `nil`.
    /// - Returns: A view wrapped in the `widget-empty` style.
    @ViewBuilder static func widgetEmpty(image: ImageSource,
                                         title: String,
                                         subtitle: String? = nil) -> some View {
        StylableGroup("widget-empty") {
            Self.init(image: image,
                      title: title,
                      subtitle: subtitle)
        }
        .padding(.vertical, 44)
        .padding(.horizontal, 34)
    }
}
