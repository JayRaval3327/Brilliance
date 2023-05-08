// Copyright © 2021 LVMH. All rights reserved.

import Foundation
import StylableSwiftUI
import MaisonKit
import Combine

extension String {
    static let userDefaultsSelectedThemeKey = "selectedThemeKey"
}

extension ThemeDisplayable.Theme {

    private static var sceneDelegate: SceneDelegate? {
        UIApplication.shared.connectedScenes.first?.delegate as? SceneDelegate
    }

    static var systemDefault: ThemeDisplayable.Theme {
        return ThemeDisplayable.Theme(identifier: "system",
                                      displayName: MKLocalizedString("theme.appearance.system", comment: "System appearance mode title"),
                                      onSelect: {
            Self.sceneDelegate?.setSystemDefaultTheme()
        })
    }

    static var light: ThemeDisplayable.Theme {
        return ThemeDisplayable.Theme(identifier: "light",
                                      displayName: MKLocalizedString("theme.appearance.light", comment: "Light mode title"),
                                      onSelect: {
                                        Self.sceneDelegate?.setLightTheme()
                                      })
    }

    static var dark: ThemeDisplayable.Theme {
        return ThemeDisplayable.Theme(identifier: "dark",
                                      displayName: MKLocalizedString("theme.appearance.dark", comment: "Dark mode title"),
                                      onSelect: {
                                        Self.sceneDelegate?.setDarkTheme()
                                      })
    }
}

extension NetworkAdapter: SettingsAdapter {

    func fetchAvailableThemes() -> ThemeDisplayable {
        let selectedThemeIdentifier = UserDefaults.standard.string(forKey: .userDefaultsSelectedThemeKey)
        return ThemeDisplayable(availableThemes: [.systemDefault, .light, .dark],
                                selectedThemeIdentifier: selectedThemeIdentifier ?? ThemeDisplayable.Theme.systemDefault.identifier)
    }

    func didSelectTheme(identifier: ThemeIdentifier) {
        UserDefaults.standard.set(identifier, forKey: .userDefaultsSelectedThemeKey)
    }

    // Example of passing in additional cells to the settings view.
    // Only viewable in debug mode
    func additionalSettingsActions() -> AnyPublisher<Result<[SettingsCell], ErrorDisplayable>, Error> {
        var cells: [SettingsCell] = []
        if Features.manager.isEnabled(.notificationCenter, defaultValue: false) {
            cells.append(SettingsCell(displayable: SettingsActionDisplayable(title: "Notification center", icon: "icon-right"),
                                      action: .routeDescriptorProvider(routeDescriptorFactory: { _ in
                return NotificationCenterRouteDescriptor()
            }, preferredPresentationStyle: .push)))
        }
#if DEBUG
        cells += [
            SettingsCell(displayable: SettingsActionDisplayable(title: "Custom action"),
                         action: .actionExecutor(action: {
                             ToastView.show(text: "Completed action", style: .success)
                         })),
            SettingsCell(displayable: SettingsActionDisplayable(title: "Custom scene"),
                         action: .sceneProvider(sceneFactory: { _ in
                             return AnyScene(scene: EmptyScene())
                         }, preferredPresentationStyle: .push)),
            SettingsCell(displayable: SettingsActionDisplayable(title: "Custom route descriptor"),
                         action: .routeDescriptorProvider(routeDescriptorFactory: { _ in
                             return EmptyRouteDescriptor()
                         }, preferredPresentationStyle: .modal)),
            SettingsCell(displayable: SettingsActionDisplayable(title: "Share sheet"),
                         action: .sceneProvider(sceneFactory: { _ in
                             return AnyScene(scene: ShareSheetScene(shareItems: [
                                .string("Shared from MaisonKit")
                             ]))
                         }, preferredPresentationStyle: .modal(embedInNavigationController: false)))
        ]
#endif
        return Just(.success(cells)).setFailureType(to: Error.self).eraseToAnyPublisher()
    }
}
