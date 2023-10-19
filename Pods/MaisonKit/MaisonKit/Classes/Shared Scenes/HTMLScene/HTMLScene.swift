//  Copyright © 2023 LVMH. All rights reserved.

import MaisonKitUI
import WebKit
import SafariServices

struct HTMLScene: Scene {

    private let htmlSource: HTMLSceneSource

    init(htmlSource: HTMLSceneSource) {
        self.htmlSource = htmlSource
    }

    func createViewController() -> UIViewController {
        switch self.htmlSource {
        case .url(let url):
            let config = SFSafariViewController.Configuration()
            let controller = SFSafariViewController(url: url, configuration: config)
            return controller
        case .string:
            return HTMLViewController()
        }
    }

    func configure(controller: UIViewController, using factory: SceneFactory) {
        if let controller = controller as? HTMLViewController,
            case .string(let html, let pageTitle, let onClose) = self.htmlSource {

            let viewModel = HTMLViewModel(pageTitle: pageTitle, html: html)
            controller.viewModel = viewModel

            if let onClose {
                controller.onClose = { [weak controller] in
                    guard let controller else { return }
                    onClose(controller)
                }
            }
        }
    }
}
