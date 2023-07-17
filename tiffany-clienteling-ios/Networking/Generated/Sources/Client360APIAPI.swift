/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.
///
/// Client360 API
/// Client360 API.
/// Version: v2

import Foundation
import Combine
import Moya
import Combine

open class Client360APIAPI: MoyaProvider<MultiTarget> {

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

extension Client360APIAPI {
    /// @summary Create an Opportunity.
    /// @description create am Opportunity.
    func clientControllerCreateOpportunity(clientId: String, validationOnly: Bool?, pageId: Int?, acceptLanguage: String?, contentType: String = "application/json", patchOrPostClient: [ResourceFieldChange]) -> AnyPublisher<ClientControllerCreateOpportunityResponses, MoyaError> {
        let target = ClientControllerCreateOpportunity(clientId: clientId, validationOnly: validationOnly, pageId: pageId, acceptLanguage: acceptLanguage, contentType: contentType, patchOrPostClient: patchOrPostClient)
        return self.buildRequest(for: target)
            .tryMap { response in
                switch response.statusCode {
                case 200:
                    let val = try response.mkMap([RecordUpdateOrCreationIssue].self, using: JSONDecoder.withISO8601Date)
                    return .status200(val)
                case 201:
                    let val = try response.mkMap(DefaultSuccessResponse.self, using: JSONDecoder.withISO8601Date)
                    return .status201(val)
                case 204:
                    let val: Void = ()
                    return .noContentResponse(val)
                case 400:
                    let val = try response.mkMap([RecordUpdateOrCreationIssue].self, using: JSONDecoder.withISO8601Date)
                    return .status400(val)
                case 401:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .unauthorizedError(val)
                case 404:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .notFoundError(val)
                case 500:
                    let val = try response.mkMap(RecordUpdateOrCreationInternalServerError.self, using: JSONDecoder.withISO8601Date)
                    return .status500(val)
                default:
                    throw MoyaError.statusCode(response)
                }
            }
            .mapError { return $0 as? MoyaError ?? MoyaError.underlying($0, nil) }
            .eraseToAnyPublisher()
    }

    /// @summary Get client's opportunities.
    /// @description Get client's opportunities.
    func clientControllerFindOpportunitiesOne(clientId: String) -> AnyPublisher<ClientControllerFindOpportunitiesOneResponses, MoyaError> {
        let target = ClientControllerFindOpportunitiesOne(clientId: clientId)
        return self.buildRequest(for: target)
            .tryMap { response in
                switch response.statusCode {
                case 200:
                    let val = try response.mkMap(Status200.self, using: JSONDecoder.withISO8601Date)
                    return .status200(val)
                case 400:
                    let val = try response.mkMap(JSendFail.self, using: JSONDecoder.withISO8601Date)
                    return .jSendBadRequestError(val)
                case 401:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .unauthorizedError(val)
                case 404:
                    let val = try response.mkMap(JSendFail.self, using: JSONDecoder.withISO8601Date)
                    return .jSendNotFoundError(val)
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

    /// @summary Get headers information of one client by ID.
    /// @description Returns Client360 page header section data.
    func clientsControllerFindHeaderOne(clientId: String) -> AnyPublisher<ClientsControllerFindHeaderOneResponses, MoyaError> {
        let target = ClientsControllerFindHeaderOne(clientId: clientId)
        return self.buildRequest(for: target)
            .tryMap { response in
                switch response.statusCode {
                case 200:
                    let val = try response.mkMap(Status200.self, using: JSONDecoder.withISO8601Date)
                    return .status200(val)
                case 400:
                    let val = try response.mkMap(JSendFail.self, using: JSONDecoder.withISO8601Date)
                    return .jSendBadRequestError(val)
                case 401:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .unauthorizedError(val)
                case 404:
                    let val = try response.mkMap(JSendFail.self, using: JSONDecoder.withISO8601Date)
                    return .jSendNotFoundError(val)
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

    /// @summary Get client's KPIs.
    /// @description Returns Client360 page KPI section data.
    func clientsControllerFindKpiOne(clientId: String) -> AnyPublisher<ClientsControllerFindKpiOneResponses, MoyaError> {
        let target = ClientsControllerFindKpiOne(clientId: clientId)
        return self.buildRequest(for: target)
            .tryMap { response in
                switch response.statusCode {
                case 200:
                    let val = try response.mkMap(Status200.self, using: JSONDecoder.withISO8601Date)
                    return .status200(val)
                case 400:
                    let val = try response.mkMap(JSendFail.self, using: JSONDecoder.withISO8601Date)
                    return .jSendBadRequestError(val)
                case 401:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .unauthorizedError(val)
                case 404:
                    let val = try response.mkMap(JSendFail.self, using: JSONDecoder.withISO8601Date)
                    return .jSendNotFoundError(val)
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

    /// @summary Get client's timeline actions.
    /// @description Returns Client360 page timeline actions options.
    func clientsControllerFindTimelineActionsOne(clientId: String) -> AnyPublisher<ClientsControllerFindTimelineActionsOneResponses, MoyaError> {
        let target = ClientsControllerFindTimelineActionsOne(clientId: clientId)
        return self.buildRequest(for: target)
            .tryMap { response in
                switch response.statusCode {
                case 200:
                    let val = try response.mkMap(Status200.self, using: JSONDecoder.withISO8601Date)
                    return .status200(val)
                case 400:
                    let val = try response.mkMap(JSendFail.self, using: JSONDecoder.withISO8601Date)
                    return .jSendBadRequestError(val)
                case 401:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .unauthorizedError(val)
                case 404:
                    let val = try response.mkMap(JSendFail.self, using: JSONDecoder.withISO8601Date)
                    return .jSendNotFoundError(val)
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

    /// @summary Get client's timeline actions.
    /// @description Returns Client360 page timeline actions options.
    func clientsControllerFindTimelineActionsOneV2(clientId: String) -> AnyPublisher<ClientsControllerFindTimelineActionsOneV2Responses, MoyaError> {
        let target = ClientsControllerFindTimelineActionsOneV2(clientId: clientId)
        return self.buildRequest(for: target)
            .tryMap { response in
                switch response.statusCode {
                case 200:
                    let val = try response.mkMap(ClientTimelineActionsV2.self, using: JSONDecoder.withISO8601Date)
                    return .status200(val)
                case 400:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .badRequestError(val)
                case 401:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .unauthorizedError(val)
                case 404:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .notFoundError(val)
                case 500:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .internalServerError(val)
                default:
                    throw MoyaError.statusCode(response)
                }
            }
            .mapError { return $0 as? MoyaError ?? MoyaError.underlying($0, nil) }
            .eraseToAnyPublisher()
    }

    /// @summary Get client's timeline V1.
    /// @description Returns Client360 page timeline section data, such as - interactions, transactions, outreaches
    func clientsControllerFindTimelineOneV1(clientId: String) -> AnyPublisher<ClientsControllerFindTimelineOneV1Responses, MoyaError> {
        let target = ClientsControllerFindTimelineOneV1(clientId: clientId)
        return self.buildRequest(for: target)
            .tryMap { response in
                switch response.statusCode {
                case 200:
                    let val = try response.mkMap(Status200.self, using: JSONDecoder.withISO8601Date)
                    return .status200(val)
                case 400:
                    let val = try response.mkMap(JSendFail.self, using: JSONDecoder.withISO8601Date)
                    return .jSendBadRequestError(val)
                case 401:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .unauthorizedError(val)
                case 404:
                    let val = try response.mkMap(JSendFail.self, using: JSONDecoder.withISO8601Date)
                    return .jSendNotFoundError(val)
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

    /// @summary Get client's timeline V2.
    /// @description Returns Client360 page timeline section data, such as - interactions, transactions, outreaches
    func clientsControllerFindTimelineOneV2(clientId: String) -> AnyPublisher<ClientsControllerFindTimelineOneV2Responses, MoyaError> {
        let target = ClientsControllerFindTimelineOneV2(clientId: clientId)
        return self.buildRequest(for: target)
            .tryMap { response in
                switch response.statusCode {
                case 200:
                    let val = try response.mkMap(ClientTimelineV2.self, using: JSONDecoder.withISO8601Date)
                    return .status200(val)
                case 400:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .badRequestError(val)
                case 401:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .unauthorizedError(val)
                case 404:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .notFoundError(val)
                case 500:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .internalServerError(val)
                default:
                    throw MoyaError.statusCode(response)
                }
            }
            .mapError { return $0 as? MoyaError ?? MoyaError.underlying($0, nil) }
            .eraseToAnyPublisher()
    }

    /// @summary Get client's timeline V3.
    /// @description Returns Client360 page timeline section data, such as - interactions, transactions, outreaches
    func clientsControllerFindTimelineOneV3(clientId: String) -> AnyPublisher<ClientsControllerFindTimelineOneV3Responses, MoyaError> {
        let target = ClientsControllerFindTimelineOneV3(clientId: clientId)
        return self.buildRequest(for: target)
            .tryMap { response in
                switch response.statusCode {
                case 200:
                    let val = try response.mkMap(ClientTimelineV3.self, using: JSONDecoder.withISO8601Date)
                    return .status200(val)
                case 400:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .badRequestError(val)
                case 401:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .unauthorizedError(val)
                case 404:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .notFoundError(val)
                case 500:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .internalServerError(val)
                default:
                    throw MoyaError.statusCode(response)
                }
            }
            .mapError { return $0 as? MoyaError ?? MoyaError.underlying($0, nil) }
            .eraseToAnyPublisher()
    }

    /// @summary create an Opportunity.
    /// @description create an opportunity.
    func opportunitiesControllerCreateClient(validationOnly: Bool?, pageId: Int?, acceptLanguage: String?, contentType: String = "application/json", patchOrPostClient: [ResourceFieldChange]) -> AnyPublisher<OpportunitiesControllerCreateClientResponses, MoyaError> {
        let target = OpportunitiesControllerCreateClient(validationOnly: validationOnly, pageId: pageId, acceptLanguage: acceptLanguage, contentType: contentType, patchOrPostClient: patchOrPostClient)
        return self.buildRequest(for: target)
            .tryMap { response in
                switch response.statusCode {
                case 200:
                    let val = try response.mkMap([RecordUpdateOrCreationIssue].self, using: JSONDecoder.withISO8601Date)
                    return .status200(val)
                case 201:
                    let val = try response.mkMap(DefaultSuccessResponse.self, using: JSONDecoder.withISO8601Date)
                    return .status201(val)
                case 204:
                    let val: Void = ()
                    return .noContentResponse(val)
                case 400:
                    let val = try response.mkMap([RecordUpdateOrCreationIssue].self, using: JSONDecoder.withISO8601Date)
                    return .status400(val)
                case 401:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .unauthorizedError(val)
                case 404:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .notFoundError(val)
                case 500:
                    let val = try response.mkMap(RecordUpdateOrCreationInternalServerError.self, using: JSONDecoder.withISO8601Date)
                    return .status500(val)
                default:
                    throw MoyaError.statusCode(response)
                }
            }
            .mapError { return $0 as? MoyaError ?? MoyaError.underlying($0, nil) }
            .eraseToAnyPublisher()
    }

    /// @summary Delete an opportunity.
    /// @description Delete an opportunity.
    func opportunitiesControllerDeleteOpportunity(opportunityId: String) -> AnyPublisher<OpportunitiesControllerDeleteOpportunityResponses, MoyaError> {
        let target = OpportunitiesControllerDeleteOpportunity(opportunityId: opportunityId)
        return self.buildRequest(for: target)
            .tryMap { response in
                switch response.statusCode {
                case 204:
                    let val: Void = ()
                    return .noContentResponse(val)
                case 400:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .badRequestError(val)
                case 401:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .unauthorizedError(val)
                case 404:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .notFoundError(val)
                case 500:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .internalServerError(val)
                default:
                    throw MoyaError.statusCode(response)
                }
            }
            .mapError { return $0 as? MoyaError ?? MoyaError.underlying($0, nil) }
            .eraseToAnyPublisher()
    }

    /// @summary Delete an opportunity product.
    /// @description Delete an opportunity product.
    func opportunitiesControllerDeleteProduct(opportunityId: String, opportunityProductId: String) -> AnyPublisher<OpportunitiesControllerDeleteProductResponses, MoyaError> {
        let target = OpportunitiesControllerDeleteProduct(opportunityId: opportunityId, opportunityProductId: opportunityProductId)
        return self.buildRequest(for: target)
            .tryMap { response in
                switch response.statusCode {
                case 204:
                    let val: Void = ()
                    return .noContentResponse(val)
                case 400:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .badRequestError(val)
                case 401:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .unauthorizedError(val)
                case 404:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .notFoundError(val)
                case 500:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .internalServerError(val)
                default:
                    throw MoyaError.statusCode(response)
                }
            }
            .mapError { return $0 as? MoyaError ?? MoyaError.underlying($0, nil) }
            .eraseToAnyPublisher()
    }

    /// @summary Get the opportunity form schema
    /// @description Get the opportunity form schema.
    func opportunitiesControllerGetFormSchema(cRMFieldName: String?, searchValue: String?, acceptLanguage: String?) -> AnyPublisher<OpportunitiesControllerGetFormSchemaResponses, MoyaError> {
        let target = OpportunitiesControllerGetFormSchema(cRMFieldName: cRMFieldName, searchValue: searchValue, acceptLanguage: acceptLanguage)
        return self.buildRequest(for: target)
            .tryMap { response in
                switch response.statusCode {
                case 200:
                    let val = try response.mkMap(FormSchema.self, using: JSONDecoder.withISO8601Date)
                    return .status200(val)
                case 400:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .badRequestError(val)
                case 401:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .unauthorizedError(val)
                case 500:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .internalServerError(val)
                default:
                    throw MoyaError.statusCode(response)
                }
            }
            .mapError { return $0 as? MoyaError ?? MoyaError.underlying($0, nil) }
            .eraseToAnyPublisher()
    }

    /// @summary Get the opportunity form schema by its id.
    /// @description Get the opportunity form schema by its id.
    func opportunitiesControllerGetFormSchemaByResourceId(opportunityId: String, acceptLanguage: String?) -> AnyPublisher<OpportunitiesControllerGetFormSchemaByResourceIdResponses, MoyaError> {
        let target = OpportunitiesControllerGetFormSchemaByResourceId(opportunityId: opportunityId, acceptLanguage: acceptLanguage)
        return self.buildRequest(for: target)
            .tryMap { response in
                switch response.statusCode {
                case 200:
                    let val = try response.mkMap(FormSchema.self, using: JSONDecoder.withISO8601Date)
                    return .status200(val)
                case 400:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .badRequestError(val)
                case 401:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .unauthorizedError(val)
                case 404:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .notFoundError(val)
                case 500:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .internalServerError(val)
                default:
                    throw MoyaError.statusCode(response)
                }
            }
            .mapError { return $0 as? MoyaError ?? MoyaError.underlying($0, nil) }
            .eraseToAnyPublisher()
    }

    /// @summary Get opportunity's products
    /// @description Get opportunity's products
    func opportunitiesControllerGetProducts(opportunityId: String, acceptLanguage: String?) -> AnyPublisher<OpportunitiesControllerGetProductsResponses, MoyaError> {
        let target = OpportunitiesControllerGetProducts(opportunityId: opportunityId, acceptLanguage: acceptLanguage)
        return self.buildRequest(for: target)
            .tryMap { response in
                switch response.statusCode {
                case 200:
                    let val = try response.mkMap(OpportunityProducts.self, using: JSONDecoder.withISO8601Date)
                    return .status200(val)
                case 400:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .badRequestError(val)
                case 401:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .unauthorizedError(val)
                case 404:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .notFoundError(val)
                case 500:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .internalServerError(val)
                default:
                    throw MoyaError.statusCode(response)
                }
            }
            .mapError { return $0 as? MoyaError ?? MoyaError.underlying($0, nil) }
            .eraseToAnyPublisher()
    }

    /// @summary Update some opportunities fields.
    /// @description Update some opportunities fields.
    func opportunitiesControllerUpdateClient(opportunityId: String, validationOnly: Bool?, pageId: Int?, acceptLanguage: String?, contentType: String = "application/json", patchOrPostClient: [ResourceFieldChange]) -> AnyPublisher<OpportunitiesControllerUpdateClientResponses, MoyaError> {
        let target = OpportunitiesControllerUpdateClient(opportunityId: opportunityId, validationOnly: validationOnly, pageId: pageId, acceptLanguage: acceptLanguage, contentType: contentType, patchOrPostClient: patchOrPostClient)
        return self.buildRequest(for: target)
            .tryMap { response in
                switch response.statusCode {
                case 200:
                    let val = try response.mkMap([RecordUpdateOrCreationIssue].self, using: JSONDecoder.withISO8601Date)
                    return .status200(val)
                case 204:
                    let val: Void = ()
                    return .noContentResponse(val)
                case 400:
                    let val = try response.mkMap([RecordUpdateOrCreationIssue].self, using: JSONDecoder.withISO8601Date)
                    return .status400(val)
                case 401:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .unauthorizedError(val)
                case 404:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .notFoundError(val)
                case 500:
                    let val = try response.mkMap(RecordUpdateOrCreationInternalServerError.self, using: JSONDecoder.withISO8601Date)
                    return .status500(val)
                default:
                    throw MoyaError.statusCode(response)
                }
            }
            .mapError { return $0 as? MoyaError ?? MoyaError.underlying($0, nil) }
            .eraseToAnyPublisher()
    }

    /// @summary Update opportunity's products
    /// @description Update opportunity's products
    func opportunitiesControllerUpdateProducts(opportunityId: String, acceptLanguage: String?, contentType: String = "application/json", body: PutOpportunityProducts?) -> AnyPublisher<OpportunitiesControllerUpdateProductsResponses, MoyaError> {
        let target = OpportunitiesControllerUpdateProducts(opportunityId: opportunityId, acceptLanguage: acceptLanguage, contentType: contentType, body: body)
        return self.buildRequest(for: target)
            .tryMap { response in
                switch response.statusCode {
                case 200:
                    let val = try response.mkMap(DefaultSuccessResponse.self, using: JSONDecoder.withISO8601Date)
                    return .status200(val)
                case 400:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .badRequestError(val)
                case 401:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .unauthorizedError(val)
                case 404:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .notFoundError(val)
                case 500:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .internalServerError(val)
                default:
                    throw MoyaError.statusCode(response)
                }
            }
            .mapError { return $0 as? MoyaError ?? MoyaError.underlying($0, nil) }
            .eraseToAnyPublisher()
    }

    /// @summary Get the product by its SKU
    /// @description Get the product by its SKU
    func productsControllerScanProductBySKU(sku: String) -> AnyPublisher<ProductsControllerScanProductBySKUResponses, MoyaError> {
        let target = ProductsControllerScanProductBySKU(sku: sku)
        return self.buildRequest(for: target)
            .tryMap { response in
                switch response.statusCode {
                case 200:
                    let val = try response.mkMap(Status200.self, using: JSONDecoder.withISO8601Date)
                    return .status200(val)
                case 400:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .badRequestError(val)
                case 401:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .unauthorizedError(val)
                case 404:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .notFoundError(val)
                case 500:
                    let val = try response.mkMap(JSON.self, using: JSONDecoder.withISO8601Date)
                    return .internalServerError(val)
                default:
                    throw MoyaError.statusCode(response)
                }
            }
            .mapError { return $0 as? MoyaError ?? MoyaError.underlying($0, nil) }
            .eraseToAnyPublisher()
    }

}
