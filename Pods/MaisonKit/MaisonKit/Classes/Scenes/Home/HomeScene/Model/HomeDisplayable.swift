// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// A structure representing the home page screen
public struct HomeDisplayable {

    /// The title of the home page
    public let title: String
    /// The widgets that should be shown in this scene
    public let widgets: [Widget]

    /// A widget that is being used in the home page
    public struct Widget: Identifiable {

        /// The ID of the widget
        public let id: String
        /// The builder of the widget
        public let builder: any WidgetDisplayable

        /// Creates a new widget
        /// - Parameters:
        ///   - id: the widget's ID
        ///   - builder: an object that conforms to the `WidgetDisplayable` protocol
        public init(id: String, builder: (any WidgetDisplayable)) {
            self.id = id
            self.builder = builder
        }
    }

    /// Creates a new Home Displayable
    /// - Parameters:
    ///   - title: Page's title
    ///   - widgets: the widgets to display
    public init(title: String, widgets: [Widget]) {
        self.title = title
        self.widgets = widgets
    }
}

