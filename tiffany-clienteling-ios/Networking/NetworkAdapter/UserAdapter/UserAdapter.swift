// Copyright © 2020 LVMH. All rights reserved.

import Foundation
import Combine
import MaisonKit
import FirebaseCrashlytics
import Moya
import FirebaseAnalytics

extension NetworkAdapter: UserAdapter {
    func getUserDetails() -> AnyPublisher<MaisonKit.User, ErrorDisplayable> {
        return self.networking.usersControllerFindCurrent()
            .unwrapDefaultSuccessResponse()
            .handleEvents(receiveOutput: { userResponse in
                NetworkAdapter.currentCurrencyCode = userResponse.data.result.user.currencyCode
                NetworkAdapter.currentStoreCode = userResponse.data.result.store.code
                NetworkAdapter.userSignature = userResponse.data.result.signature
                Crashlytics.setMaisonKitKeysAndValues()
                FirebaseAnalytics.Analytics.setUserProperty(userResponse.data.result.user.email, forName: "email")
            }, receiveCompletion: { completion in
                if case .failure(let error) = completion,
                   let error = error as? MoyaError,
                   let data = error.response?.data,
                   let response = try? JSONDecoder().decode(DefaultErrorResponse.self, from: data) {
                    AlertPresenter.show(title: response.name,
                                        message: response.errors.first?.message,
                                        actions: [.confirm(title: "Close")])
                    
                }
            })
            .mapToViewModel { response in
                let user = MaisonKit.User(response.data.result)
                return user
            }
    }
}

// MARK: - Users
extension MaisonKit.User {
    init(_ userInfo: UserInfo) {
        let role: Role? = {
            if let roleId = userInfo.user.role?.id, let roleName = userInfo.user.role?.name {
                return Role(id: roleId, name: roleName)
            }
            return nil
        }()
        let crmInfo: UserContact? = {
            if let email = userInfo.contact?.email, let information = userInfo.contact?.information {
                return UserContact(information: MKLocalizedString(information, comment: ""), email: email)
            }
            return nil
        }()
        let storeId = userInfo.store.id
        let storeName = userInfo.store.name
        let storeCode = userInfo.store.code
        let store = MaisonKit.Store(id: storeId, code: storeCode, name: storeName)

        let id = userInfo.user.id
        let name = userInfo.user.firstName ?? Localization.Strings.notAvailable

        let displayFields = userInfo.displayFields.map {
            TypedField(id: $0.apiName,
                       title: MKLocalizedString($0.translationKey ?? Localization.Strings.notAvailable, comment: "The translation for this typed field"),
                       value: MaisonKit.TypedValue(from: $0),
                       isCopyable: $0.isCopyable)
        }
        self.init(id: id, email: userInfo.user.email, name: name, role: role, store: store, contact: crmInfo, displayFields: displayFields)
    }
}

extension Crashlytics {
    static func setMaisonKitKeysAndValues() {
        let crashlyticsKeysAndValues: [String: Any] = [
            "Client advisor ID": MaisonKitUser.currentLoggedInUser?.id ?? "",
            "Store code": MaisonKitUser.currentLoggedInUser?.store?.code ?? "",
            "Client advisor email": MaisonKitUser.currentLoggedInUser?.email ?? ""
        ]
        Crashlytics.crashlytics().setCustomKeysAndValues(crashlyticsKeysAndValues)
    }
}
// MARK: - Error
struct DefaultErrorResponse: Codable {
    let name: String
    let status: Int
    let path: String
    let errors: [ErrorElement]
}

// MARK: - ErrorElement
struct ErrorElement: Codable {
    let path, message, errorCode: String
}
