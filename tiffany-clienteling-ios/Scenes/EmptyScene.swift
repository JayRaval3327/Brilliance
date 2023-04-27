// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import MaisonKit
import UIKit

struct EmptyScene: Scene {
    public func createViewController() -> UIViewController {
        let viewController = UIViewController()
        viewController.title = "Empty screen"
        viewController.view.backgroundColor = .white
        return viewController
    }

    public func configure(controller: UIViewController, using factory: SceneFactory) { }
}

struct EmptyRouteDescriptor: RouteDescriptor {
    static var identifier: Identifier = "emptyRouteDescriptor"
}
