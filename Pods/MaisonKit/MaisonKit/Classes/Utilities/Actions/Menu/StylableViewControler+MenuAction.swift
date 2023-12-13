// Copyright © 2021 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI
import MaisonKitUI

extension StylableViewController {
    func addMenuItemsBarButtonIfNeeded(actions: [MenuAction],
                                       imageIdentifier: StylistIdentifier = "icon-more",
                                       handleActionTypeAction: @escaping (MenuAction) -> Void) {
        if let item = self.buildMenuItemsBarButton(actions: actions,
                                                   title: .image(.styledImage(identifier: imageIdentifier)),
                                                   handleActionTypeAction: handleActionTypeAction) {
            item.accessibilityIdentifier = "right_menu_button"
            self.setRightBarButtonItems([item])
        }
    }

    func buildMenuItemsBarButton(actions: [MenuAction],
                                 title: NavigationButton.Title,
                                 handleActionTypeAction: @escaping (MenuAction) -> Void) -> UIBarButtonItem? {
        let menuItems: [UIAction] = actions
            .filter { $0.isEnabled }
            .map { action in

                let image = action.imageIdentifier.map { self.stylist.uiImage(for: $0) } ?? nil
                let actionResult = UIAction(title: action.localizedTitle, image: image) { _ in
                    handleActionTypeAction(action)
                }
                if let accessIdentifier = action.accessibilityIdentifier {
                    actionResult.accessibilityIdentifier = accessIdentifier
                }
                return actionResult
            }
        guard !menuItems.isEmpty else { return nil }
        let menu = UIMenu(children: menuItems)
        switch title {
        case .text(let string):
            return UIBarButtonItem(title: string,
                                   image: nil,
                                   primaryAction: nil,
                                   menu: menu)
        case .image(let imageSource):
            switch imageSource {
            case .disk(name: let name, let bundle):
                return UIBarButtonItem(title: nil,
                                       image: UIImage(named: name, in: bundle, with: nil),
                                       primaryAction: nil,
                                       menu: menu)
            case .styledImage(let identifier):
                return UIBarButtonItem(title: nil,
                                       image: self.stylist.uiImage(for: identifier),
                                       primaryAction: nil,
                                       menu: menu)
            case .system(let name):
                return UIBarButtonItem(title: nil,
                                       image: UIImage(systemName: name),
                                       primaryAction: nil,
                                       menu: menu)
            default:
                return nil
            }
        case .loading:
            return UIBarButtonItem(customView: UIHostingController(rootView: SpinnerView()).view)
        }
    }
}
