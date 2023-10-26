// Copyright © 2020 LVMH. All rights reserved.

import UIKit
import Combine
import SwiftUI
import MaisonKit
import StylableSwiftUI
import MaisonKitAuth
import FirebaseCrashlytics
import CoreSpotlight
import Biodag
import FirebaseAnalytics

final class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?
    var appCoordinator: AppCoordinator?
    var toastViewPresenter: ToastViewPresenter?
    var stylist: Stylist?
    var styleContainer: UIKitStyleContainer?
    var alertPresenter: AlertPresenter?

    // To be removed. temporary code until we place notification center in the correct place.
    @Inject var notificationCenterAdapter: NotificationCenterAdapter
    @Inject private var userAdapter: UserAdapter
    var cancellables = Set<AnyCancellable>()
    var dashboardManager: DashboardRefresher?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        // Use this method to optionally configure and attach the UIWindow `window` to the provided UIWindowScene `scene`.
        // If using a storyboard, the `window` property will automatically be initialized and attached to the scene.
        // This delegate does not imply the connecting scene or session are new (see `application:configurationForConnectingSceneSession` instead).
        guard let windowScene = (scene as? UIWindowScene), !isRunningTests() else { return }

        self.window = UIWindow(windowScene: windowScene)

        let registry = SceneRegistry()
        MaisonKit.initialize(sceneRegistry: registry)

//        self.setupFeatureFlags()

        let stylist = self.createStylist()
        let styleContainer = UIKitStyleContainer.create(with: stylist)

        styleContainer.addProperty(identifier: "form-type-toggle/toggle") {
            [.backgroundColor(UIColor(Color(hex: "0ABAB5")))]
        }

        self.styleContainer = styleContainer
        
        let webstylist = self.setupWebStylist(with: stylist)
        
        let factory = SceneFactory(stylist: stylist, styleContainer: styleContainer, webStylist: webstylist, registry: registry)

        registry.registerScene { (descriptor: TemplateSelectionRouteDescriptor) in
            return TemplateSelectionScene(outreachFlowItem: descriptor.outreachFlowItem,
                                          assetURLs: descriptor.assetURLs,
                                          getTemplates: descriptor.getTemplates,
                                          onDone: descriptor.onDone,
                                          onCancel: descriptor.onCancel)
        }
        
        registry.registerScene { (descriptor: SMSComposerRouteDescriptor) in
            return SMSComposerScene(messageData: MessageData(from: descriptor.messageData), onDone: descriptor.onDone)
        }

        let createMainController: () -> UIViewController = {
            let controller = self.createMainController(factory: factory, styleContainer: styleContainer)
            // Configure the InboundItemHandler to handle notifications when the user is logged in only
            self.updateUserDetails()
            InboundItemHandler.default.configure(withWindowScene: windowScene, sceneFactory: factory, stylist: stylist)
            return controller
        }

        let authorizationEndpoint = URL(string: Config.default.authURL)!
        let tokenEndpoint = URL(string: Config.default.tokenURL)!
        MaisonKitAuth.configure(withAuthURL: authorizationEndpoint, tokenURL: tokenEndpoint)

        let createLoginController: (AuthenticationDelegate) -> UIViewController = { delegate in
            return self.createLoginController(factory: factory, delegate: delegate)
        }

        self.setupLogoutListeners()
        UNUserNotificationCenter.current().delegate = self

        self.appCoordinator = AppCoordinator(window: self.window,
                                             stylist: stylist,
                                             delegate: self,
                                             loginControllerFactory: createLoginController,
                                             mainControllerFactory: createMainController)
        if let window {
            self.toastViewPresenter = ToastViewPresenter(window: window, windowScene: windowScene, stylist: stylist, sceneFactory: factory)
            self.toastViewPresenter?.listenToToasts()
            self.alertPresenter = AlertPresenter(windowScene: windowScene, sceneFactory: factory)
        }

        // Handle notifications when the app is launched from tapping a notification
        if let notificationOption = connectionOptions.notificationResponse?.notification.request.content {
            self.handleNotification(content: notificationOption)
        }

        // If the app was opened from a URL deep-link, handle that
        if let urlContext = connectionOptions.urlContexts.first {
            self.handleAppOpenFromDeepLink(url: urlContext.url)
        }
    }

    func scene(_ scene: UIScene, continue userActivity: NSUserActivity) {
        guard let userInfo = userActivity.userInfo as? [String: Any] else { return }
        guard userActivity.activityType == CSSearchableItemActionType else { return }
        DispatchQueue.main.async {
            InboundItemHandler.default.handleInboundItem(identifier: .coreSpotlightSearch, data: userInfo)
        }
    }

    private func createStylist() -> Stylist {
        let stylist = Stylist.create()
        self.stylist = stylist
        self.setLightTheme()
        return stylist
    }
}

// MARK: - Theming
extension SceneDelegate {

    func updateUserDetails() {
        self.userAdapter.getUserDetails()
            .sink { _ in } receiveValue: { user in
                MaisonKitUser.currentLoggedInUser = user
            }
            .store(in: &self.cancellables)
    }
    
    func sceneDidBecomeActive(_ scene: UIScene) {
        // Check if the current theme is system default
        // If it is, then we reset the theme in the stylist to make sure we're on the latest theme
        // in case the user has changed their preferences while the app was backgrounded
        let currentTheme = UserDefaults.standard.string(forKey: .userDefaultsSelectedThemeKey)
        if currentTheme == ThemeDisplayable.Theme.systemDefault.identifier {
            let previousTheme = self.stylist?.currentTheme
            self.setSystemDefaultTheme()
            if previousTheme != self.stylist?.currentTheme {
                // If the theme has changed, we fire a notification to make sure all elements are updated
                NotificationCenter.default.post(name: .themeDidChangeNotification, object: nil)
            }
        }
    }

    func setLightTheme() {
        self.stylist?.currentTheme = nil
        self.window?.overrideUserInterfaceStyle = .light
    }

    func setDarkTheme() {
        self.stylist?.currentTheme = .dark
        self.window?.overrideUserInterfaceStyle = .dark
    }

    func setSystemDefaultTheme() {
        switch UIScreen.main.traitCollection.userInterfaceStyle {
        case .light, .unspecified:
            self.stylist?.currentTheme = nil
        case .dark:
            self.stylist?.currentTheme = .dark
        @unknown default:
            self.stylist?.currentTheme = nil
        }
        self.window?.overrideUserInterfaceStyle = .unspecified
    }
}

// MARK: - Handle registering and unregistering from notifications
private extension SceneDelegate {
    func setupLogoutListeners() {
        NotificationCenter.default.publisher(for: .userDidLogoutNotificationName).sink { _ in
            UIApplication.shared.unregisterForRemoteNotifications()
            MaisonKitUser.currentLoggedInUser = nil
            Crashlytics.setMaisonKitKeysAndValues()
            FirebaseAnalytics.Analytics.setUserProperty(nil, forName: "email")
        }.store(in: &self.cancellables)
    }
}

// MARK: - Make initial view controllers
private extension SceneDelegate {
    
    func createMainController(factory: SceneFactory, styleContainer: UIKitStyleContainer) -> UIViewController {
        let controller = StylableTabBarController()
        controller.styleContainer = styleContainer
        //        let viewControllers: [UIViewController] = {
        let viewControllers = [
            self.buildHomeTab(factory: factory),
            self.buildClientsTab(factory: factory),
            self.buildOpportunitiesTab(factory: factory),
            self.buildDashboardTab(factory: factory)
        ]
        //            if Features.manager.isEnabled(.bookAnAppointment) {
        //                return [
        //                    self.buildAppointmentsTab(factory: factory)
        //                ] + allControllers
        //            } else {
        //                return allControllers
        //            }
        //        }()
        
        controller.viewControllers = viewControllers
        return controller
    }

    func createLoginController(factory: SceneFactory, delegate: AuthenticationDelegate) -> UIViewController {
        let scene = factory.retrieveScene(with: AuthenticationRouteDescriptor(delegate: delegate,
                                                                              performLogin: { [weak self] onDone in
                                                                                self?.attemptToLogin(loginResult: onDone)
        }))
        let controller = factory.createViewController(scene)
        return controller
    }
}

// MARK: - Handling notifications
private extension SceneDelegate {
    func handleNotification(content: UNNotificationContent) {

        // We only support certain types of notifications
        let identifier = InboundItemIdentifier(pushNotificationCategoryIdentifier: content.categoryIdentifier)

        guard let identifier = identifier else { return }
        guard let userInfo = content.userInfo as? [String: Any] else { return }

        if let notificationCenterId = (userInfo["aps"] as? [String: Any])?["notificationId"] as? String {
            self.markNotificationItemAsRead(notificationCenterId: notificationCenterId)
        }
        DispatchQueue.main.async {
            InboundItemHandler.default.handleInboundItem(identifier: identifier, data: userInfo)
        }
    }

    func markNotificationItemAsRead(notificationCenterId: String) {
        Task {
            do {
                try await self.notificationCenterAdapter.markItemAsRead(itemID: notificationCenterId).getResultAsync()
            } catch { }
        }
    }
 }

/// Conform to UNUserNotificationCenterDelegate to display notifications as banners when the app is in the foreground.
extension SceneDelegate: UNUserNotificationCenterDelegate {

    func userNotificationCenter(_ center: UNUserNotificationCenter,
                                willPresent notification: UNNotification,
                                withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
        HapticGenerator.success()
        completionHandler(.banner)
    }

    /// Handle notifications arriving while the app is in the foreground
    func userNotificationCenter(_ center: UNUserNotificationCenter, didReceive response: UNNotificationResponse, withCompletionHandler completionHandler: @escaping () -> Void) {
        self.handleNotification(content: response.notification.request.content)
        completionHandler()
    }
}

extension Mirror {
    static func match<T>(for thing: Any,
                         name: String,
                         matching: T.Type = T.self) -> T? {
        return Mirror(reflecting: thing).children.first { $0.label == name }?.value as? T
    }
    func match<T>(name: String,
                  matching: T.Type = T.self) -> T? {
        self.children.first { $0.label == name }?.value as? T
    }
}

extension MessageData {
    private struct Constants {
        static let messageContentKey = "content"
        static let messageRecipientsKey = "recipients"
    }
    
    init(from messageData: MaisonKit.MessageData) {
        let reflection = Mirror(reflecting: messageData)
        let message: String = reflection.match(name: Constants.messageContentKey) ?? ""
        let recipients: [String] = reflection.match(name: Constants.messageRecipientsKey) ?? []
        self.init(recipients: recipients,
                  content: message,
                  assets: ImageCache.shared.getCurrentImageDatas())
    }
}
