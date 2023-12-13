// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import UIKit
import StylableSwiftUI
import SwiftUI
import MaisonKitUI

/// A built-in widget that presents news information
public struct NewsWidgetDisplayable: WidgetDisplayable {

    private enum Labels {
        static let unableToOpenURLError = MKLocalizedString("home.widgets.news.error.unable-open-url.message",
                                                            comment: "The error message to show when we want to load a URL but we are unable to")
    }

    private let perform: (ActionType) -> Void
    private let handler: WidgetDataHandler<NewsWidget>
    private let urlOpener: URLOpener

    /// Creates a new `NewsWidget`
    /// - Parameters:
    ///   - perform: a closure with an action to perform
    ///   - handler: handler for the widget data
    ///   - urlOpener: 
    public init(perform: @escaping (ActionType) -> Void,
                handler: WidgetDataHandler<NewsWidget>,
                urlOpener: URLOpener = UIApplication.shared) {
        self.perform = perform
        self.handler = handler
        self.urlOpener = urlOpener
    }

    public func buildWidget() -> some View {
        return NewsWidgetView(handler: self.handler, onItemSelected: { item in
            let action: ActionType = {
                switch item.content {
                case .html(let html):
                    return .routeDescriptorProvider(routeDescriptorFactory: { actionTypeHandler in
                        HTMLRouteDescriptor(htmlSource: .string(html: html,
                                                                pageTitle: item.title,
                                                                onClose: actionTypeHandler.onDone))
                    }, preferredPresentationStyle: .fullScreenModal)
                case .url(let url):
                    if self.urlOpener.canOpenURL(url) {
                        return .routeDescriptorProvider(routeDescriptorFactory: { _ in
                            HTMLRouteDescriptor(htmlSource: .url(url))
                        }, preferredPresentationStyle: .fullScreenModal(embedInNavigationController: false))
                    } else {
                        return .actionExecutor(action: {
                            ToastView.show(text: Labels.unableToOpenURLError, style: .error)
                        })
                    }
                }
            }()
            self.perform(action)
        })
    }
}
