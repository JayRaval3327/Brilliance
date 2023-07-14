/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.
///
/// Users API
/// Users API is an API to interact with the connected user data.
/// Version: v1

import Foundation
import Combine
import Moya
import Combine

open class UsersAPIAPI: MoyaProvider<MultiTarget> {

    override init(endpointClosure: @escaping EndpointClosure = MoyaProvider.defaultEndpointMapping,
                  requestClosure: @escaping RequestClosure = MoyaProvider<Target>.defaultRequestMapping,
                  stubClosure: @escaping StubClosure = MoyaProvider.neverStub,
                  callbackQueue: DispatchQueue? = nil,
                  session: Session = MoyaProvider<Target>.defaultAlamofireSession(),
                  plugins: [PluginType] = [],
                  trackInflights: Bool = false) {

        super.init(endpointClosure: endpointClosure,
                   requestClosure: requestClosure,
                   stubClosure: stubClosure,
                   callbackQueue: callbackQueue,
                   session: session,
                   plugins: plugins,
                   trackInflights: trackInflights)
    }

    /// There is authentication via http Authorization header defined
    /// You can use this initializer to pass in a tokenClosure and use the default
    /// Moya `AccessTokenPlugin`.
    public init(endpointClosure: @escaping EndpointClosure = MoyaProvider.defaultEndpointMapping,
                requestClosure: @escaping RequestClosure = MoyaProvider<Target>.defaultRequestMapping,
                stubClosure: @escaping StubClosure = MoyaProvider.neverStub,
                tokenClosure: @escaping (AccessTokenAuthorizable) -> String,
                callbackQueue: DispatchQueue? = nil,
                session: Session = MoyaProvider<Target>.defaultAlamofireSession(),
                plugins: [PluginType] = [],
                trackInflights: Bool = false) {

        let allPlugins = plugins + [AccessTokenPlugin(tokenClosure: { target in
            guard let target = target as? AccessTokenAuthorizable else { return "" }
            return tokenClosure(target)
        })]

        super.init(endpointClosure: endpointClosure,
                   requestClosure: requestClosure,
                   stubClosure: stubClosure,
                   callbackQueue: callbackQueue,
                   session: session,
                   plugins: allPlugins,
                   trackInflights: trackInflights)
    }

    public func buildRequest(for target: TargetType) -> AnyPublisher<Response, MoyaError> {
        return self.requestPublisher(MultiTarget(target))
            .filterSuccessfulStatusCodes()
    }
}

extension UsersAPIAPI {
    /// @summary Get the device tokens of an advisor.
    /// @description Get the device tokens of an advisor. By default, returns the device tokens of the connected user. If `advisorId` query parameter is supplied, returns his device tokens.
    func getNotificationsRegistrationsTokens(advisorId: String?) -> AnyPublisher<GetNotificationsRegistrationsTokensResponses, MoyaError> {
        let target = GetNotificationsRegistrationsTokens(advisorId: advisorId)
        return self.buildRequest(for: target)
            .tryMap { response in
                switch response.statusCode {
                case 200:
                    let val = try response.mkMap(GetNotificationsRegistrationsTokensResponse.self, using: JSONDecoder.withISO8601Date)
                    return .getNotificationsRegistrationsTokens(val)
                case 400:
                    let val = try response.mkMap(JSendFail.self, using: JSONDecoder.withISO8601Date)
                    return .jSendBadRequestError(val)
                case 401:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .unauthorizedError(val)
                case 500:
                    let val = try response.mkMap(JSendError.self, using: JSONDecoder.withISO8601Date)
                    return .jSendInternalServerError(val)
                default:
                    throw MoyaError.statusCode(response)
                }
            }
            .mapError { return $0 as? MoyaError ?? MoyaError.underlying($0, nil) }
            .eraseToAnyPublisher()
    }

    /// @summary Register device's token to the connected user.
    /// @description Register device's Firebase token to the connected user.
    /// * If the token already exists for the requesting user, updates its last_updated field.
    /// * If the token already exists for a different user, deletes the token from his user and adds it to the requesting user.
    /// Note: use the notifications microservice endpoints instead.
    func registerToNotifications(contentType: String = "application/json", registerToNotificationsBody: RegisterToNotificationsBody?) -> AnyPublisher<RegisterToNotificationsResponses, MoyaError> {
        let target = RegisterToNotifications(contentType: contentType, registerToNotificationsBody: registerToNotificationsBody)
        return self.buildRequest(for: target)
            .tryMap { response in
                switch response.statusCode {
                case 204:
                    let val: Void = ()
                    return .noContentResponse(val)
                case 400:
                    let val = try response.mkMap(JSendFail.self, using: JSONDecoder.withISO8601Date)
                    return .jSendBadRequestError(val)
                case 401:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .unauthorizedError(val)
                case 500:
                    let val = try response.mkMap(JSendError.self, using: JSONDecoder.withISO8601Date)
                    return .jSendInternalServerError(val)
                default:
                    throw MoyaError.statusCode(response)
                }
            }
            .mapError { return $0 as? MoyaError ?? MoyaError.underlying($0, nil) }
            .eraseToAnyPublisher()
    }

    /// @summary Unregister a token from the connected user.
    /// @description Unregister a Firebase token from the connected user.
    func unregisterToNotifications(token: Token) -> AnyPublisher<UnregisterToNotificationsResponses, MoyaError> {
        let target = UnregisterToNotifications(token: token)
        return self.buildRequest(for: target)
            .tryMap { response in
                switch response.statusCode {
                case 204:
                    let val: Void = ()
                    return .noContentResponse(val)
                case 400:
                    let val = try response.mkMap(JSendFail.self, using: JSONDecoder.withISO8601Date)
                    return .jSendBadRequestError(val)
                case 401:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .unauthorizedError(val)
                case 500:
                    let val = try response.mkMap(JSendError.self, using: JSONDecoder.withISO8601Date)
                    return .jSendInternalServerError(val)
                default:
                    throw MoyaError.statusCode(response)
                }
            }
            .mapError { return $0 as? MoyaError ?? MoyaError.underlying($0, nil) }
            .eraseToAnyPublisher()
    }

    /// @summary Get information about the logged in user.
    /// @description Get information about the logged in user.
    func usersControllerFindCurrent() -> AnyPublisher<UsersControllerFindCurrentResponses, MoyaError> {
        let target = UsersControllerFindCurrent()
        return self.buildRequest(for: target)
            .tryMap { response in
                switch response.statusCode {
                case 200:
                    let val = try response.mkMap(Status200.self, using: JSONDecoder.withISO8601Date)
                    return .status200(val)
                case 401:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .unauthorizedError(val)
                case 500:
                    let val = try response.mkMap(JSendError.self, using: JSONDecoder.withISO8601Date)
                    return .jSendInternalServerError(val)
                default:
                    throw MoyaError.statusCode(response)
                }
            }
            .mapError { return $0 as? MoyaError ?? MoyaError.underlying($0, nil) }
            .eraseToAnyPublisher()
    }

    /// @summary Add to address book
    /// @description Add client to address book
    func usersControllerInsertToAddressBook(clientId: String) -> AnyPublisher<UsersControllerInsertToAddressBookResponses, MoyaError> {
        let target = UsersControllerInsertToAddressBook(clientId: clientId)
        return self.buildRequest(for: target)
            .tryMap { response in
                switch response.statusCode {
                case 201:
                    let val = try response.mkMap(DefaultSuccessResponse.self, using: JSONDecoder.withISO8601Date)
                    return .status201(val)
                case 400:
                    let val = try response.mkMap(JSendFail.self, using: JSONDecoder.withISO8601Date)
                    return .jSendBadRequestError(val)
                case 401:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .unauthorizedError(val)
                case 500:
                    let val = try response.mkMap(JSendError.self, using: JSONDecoder.withISO8601Date)
                    return .jSendInternalServerError(val)
                default:
                    throw MoyaError.statusCode(response)
                }
            }
            .mapError { return $0 as? MoyaError ?? MoyaError.underlying($0, nil) }
            .eraseToAnyPublisher()
    }

}
