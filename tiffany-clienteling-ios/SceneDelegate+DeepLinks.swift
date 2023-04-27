// Copyright © 2021 LVMH. All rights reserved.

import Foundation
import MaisonKit

// MARK: - Deep links
extension SceneDelegate {

    func scene(_ scene: UIScene, openURLContexts URLContexts: Set<UIOpenURLContext>) {
        guard let context = URLContexts.first else { return }
        self.handleAppOpenFromDeepLink(url: context.url)
    }

    func handleAppOpenFromDeepLink(url: URL) {
        // There are no currently supported deep-links
    }
}
