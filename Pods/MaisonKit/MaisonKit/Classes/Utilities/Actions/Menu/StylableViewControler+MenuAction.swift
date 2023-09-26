// Copyright © 2021 LVMH. All rights reserved.

import StylableSwiftUI

extension StylableViewController {
    func addMenuItemsBarButtonIfNeeded(actions: [MenuAction],
                                       imageIdentifier: StylistIdentifier = "icon-more",
                                       handleActionTypeAction: @escaping (MenuAction) -> Void) {
        if let item = self.buildMenuItemsBarButton(actions: actions,
                                                   imageIdentifier: imageIdentifier,
                                                   handleActionTypeAction: handleActionTypeAction) {
            item.accessibilityIdentifier = "right_menu_button"
            self.setRightBarButtonItems([item])
        }
    }

    func buildMenuItemsBarButton(actions: [MenuAction],
                                 imageIdentifier: StylistIdentifier,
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
        return UIBarButtonItem(title: nil,
                               image: self.stylist.uiImage(for: imageIdentifier),
                               primaryAction: nil,
                               menu: menu)
    }
}
