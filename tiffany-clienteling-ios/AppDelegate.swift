//  Copyright (c) 2020 LVMH. All rights reserved.

import UIKit
import MaisonKit
import MaisonKitAuth
import SwiftUI
import Firebase
import Biodag
import Combine

@UIApplicationMain
final class AppDelegate: UIResponder, UIApplicationDelegate {

    private let networkAdapter = NetworkAdapter()
    @AppStorage("fcmToken") private var firebaseNotificationToken: String?

    private lazy var dependencies = DependencyResolver {
//        Module { self.networkAdapter as ClientsAdapter }
//        Module { self.networkAdapter as UserAdapter }
//        Module { self.networkAdapter as CatalogDetailsAdapter }
//        Module { self.networkAdapter as OutreachAdapter }
//        Module { self.networkAdapter as LocalizationAdapter }
//        Module { self.networkAdapter as CatalogAdapter }
//        Module { self.networkAdapter as ClientListAdapter }
//        Module { self.networkAdapter as DashboardAdapter }
//        Module { self.networkAdapter as Client360Adapter }
        Module { self.networkAdapter as CustomOutreachAdapter }
//        Module { self.networkAdapter as TransactionAdapter }
//        Module { self.networkAdapter as TimelineClientEventAdapter }
//        Module { self.networkAdapter as ProductShareAdapter }
//        Module { self.networkAdapter as PayByLinkAdapter }
//        Module { self.networkAdapter as ProductCuratorAdapter }
//        Module { self.networkAdapter as SettingsAdapter }
//        Module { self.networkAdapter as AppointmentsAdapter }
//        Module { self.networkAdapter as NPSAdapter }
//        Module { self.networkAdapter as NotificationCenterAdapter }
        Module { self.networkAdapter as ClientPurchasesAdapter }
        Module(scope: .singleton) { MockClientsAdapter() as ClientsAdapter }
        Module(scope: .singleton) { MockClientListAdapter() as ClientListAdapter }
        Module(scope: .singleton) { MockClient360Adapter() as Client360Adapter }
        Module(scope: .singleton) { MockEditClientAdapter() as any EditClientAdapter }
        Module(scope: .singleton) { LoadableClientListStore() as LoadableClientListStoring }
        Module(scope: .singleton) { MockOutreachAdapter() as OutreachAdapter }
        Module(scope: .singleton) { MockTransactionAdapter() as TransactionAdapter }
        Module(scope: .singleton) { MockTimelineClientEventAdapter() as TimelineClientEventAdapter }
        Module(scope: .singleton) { MockCreateClientAdapter() as CreateClientAdapter }
        Module(scope: .singleton) { LoadableClientListStore() as LoadableClientListStoring }
        Module(scope: .singleton) { DefaultNotificationsAdapter() as NotificationsAdapter }
        Module(scope: .singleton) { MockOpportunityFormAdapter() as OpportunityFormAdapter }
        Module(scope: .singleton) { MockOpportunityListAdapter() as OpportunitiesAdapter }
    }

    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        // Override point for customization after application launch.
        if isRunningTests() {
            return true
        }

        Server.selected = {
            if Config.default.environment == "dev" { return .development }
            if Config.default.environment == "staging" { return .staging }
            return .production
        }()

        self.dependencies.build()
        FirebaseApp.configure()
        Crashlytics.setMaisonKitKeysAndValues()
        Analytics.register(provider: ConsoleProvider())
        Analytics.register(provider: FirebaseProvider())
        Localization.setup()
        if SceneDelegate.hasAllLoginRequirements {
            self.networkAdapter.initCurator()
        }

        // Set up notifications registration
        Messaging.messaging().delegate = self

        return true
    }

    func application(_ application: UIApplication,
                     configurationForConnecting connectingSceneSession: UISceneSession,
                     options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        // Called when a new scene session is being created.
        // Use this method to select a configuration to create the new scene with.
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }
}

extension AppDelegate: MessagingDelegate {

    func application(_ application: UIApplication, didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
        Messaging.messaging().token { [weak self] token, _ in
            guard let token else { return }
            self?.updateRegistrationToken(fcmToken: token)
        }
    }

    func messaging(_ messaging: Messaging, didReceiveRegistrationToken fcmToken: String?) {
        guard let fcmToken, UIApplication.shared.isRegisteredForRemoteNotifications else { return }
        self.updateRegistrationToken(fcmToken: fcmToken)
    }

    private func updateRegistrationToken(fcmToken: String) {
        guard fcmToken != self.firebaseNotificationToken else { return }
        Task { [weak self] in
            do {
                try await self?.networkAdapter.registerForNotifications(token: fcmToken).getAsync()
                self?.firebaseNotificationToken = fcmToken
            } catch {
                UIApplication.shared.unregisterForRemoteNotifications()
                self?.firebaseNotificationToken = nil
            }
        }
    }
}
