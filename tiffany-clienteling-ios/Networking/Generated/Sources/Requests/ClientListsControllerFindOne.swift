/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation
import Moya

/// @summary Get a client list by ID.
/// @description Get a client list by ID.
/// 
/// **How to use pagination?**
/// 
/// If the request results size is larger than the provided `pageSize` value, `next_cursor` will be added to the response object.
/// 
/// Assuming the following request returns more than the requested `(pageSize=200)` amount of results -
/// 
/// > `GET https://domain.com/path?pageSize=200`
/// > ```
/// > RESPONSE
/// > {
/// >   "status": "success",
/// >   "data": {
/// >     "source": "Example Plugin",
/// >     "actionId": "00000000",
/// >     "result": {
/// >       "clients": [
/// >         { ... }
/// >       ],
/// >       "totalNumberOfClients": 1232,
/// >       "next_cursor": "01g5E00001Ned2tQAB"
/// >     }
/// >   }
/// > }
/// > ```
/// To paginate further results, the next request should specify the original's query page size and cursor -
/// 
/// > `GET https://domain.com/path?pageSize=200&cursor=01g5E00001Ned2tQAB`
struct ClientListsControllerFindOne: TargetType {
    /// Get a client list by ID.
    /// 
    /// **How to use pagination?**
    /// 
    /// If the request results size is larger than the provided `pageSize` value, `next_cursor` will be added to the response object.
    /// 
    /// Assuming the following request returns more than the requested `(pageSize=200)` amount of results -
    /// 
    /// > `GET https://domain.com/path?pageSize=200`
    /// > ```
    /// > RESPONSE
    /// > {
    /// >   "status": "success",
    /// >   "data": {
    /// >     "source": "Example Plugin",
    /// >     "actionId": "00000000",
    /// >     "result": {
    /// >       "clients": [
    /// >         { ... }
    /// >       ],
    /// >       "totalNumberOfClients": 1232,
    /// >       "next_cursor": "01g5E00001Ned2tQAB"
    /// >     }
    /// >   }
    /// > }
    /// > ```
    /// To paginate further results, the next request should specify the original's query page size and cursor -
    /// 
    /// > `GET https://domain.com/path?pageSize=200&cursor=01g5E00001Ned2tQAB`
    enum ClientListViewTypeParam: String, Codable, Equatable, CaseIterable {
        case classic = "classic"
        case tabs = "tabs"
    }
    ///The list Id to use
    let listId: String
    ///Clientlist members filtering preference
    let filters: FiltersQueryParam?
    ///The amount of result to receive in one query.
    let pageSize: Int?
    ///A cursor to keep track of pagination data in case changes were made after fetching results.
    let cursor: String?
    ///Clientlist members sorting preferences. The following example will be translated to `sort[key]=name&sort[order]=asc`
    let sort: SortKeyValue?
    ///Determines how to display the client list members.
    /// 
    /// Depending on the value of this param, you can have the former (classic) display with all the clients in a single view,
    /// or have them separated in tabs that you'll define.
    /// 
    /// If this value is not defined, the client list view will be classic (all clients in a single view without tabs).
    let viewType: ClientListsControllerFindOne.ClientListViewTypeParam?
    ///The id of the tab for which you want to reload the data.
    /// If this value is not defined, the endpoint will reload the data for all the tabs.
    /// 
    /// Note: If you choose the client view type `classic`, this parameter will be ignored.
    let tabId: String?
    ///The index of the page to query. Counting starts from 0
    let pageIndex: Int?

    init(listId: String, filters: FiltersQueryParam?, pageSize: Int?, cursor: String?, sort: SortKeyValue?, viewType: ClientListsControllerFindOne.ClientListViewTypeParam?, tabId: String?, pageIndex: Int?) {
        self.listId = listId
        self.filters = filters
        self.pageSize = pageSize
        self.cursor = cursor
        self.sort = sort
        self.viewType = viewType
        self.tabId = tabId
        self.pageIndex = pageIndex
    }

    var headers: [String: String]? {
        return nil
    }

    var path: String {
        var path = "/clientlists/v1/lists/clients/{listId}"
        let formatter = PathFormatter()
        let listIdSafe = formatter.format(value: self.listId)
        path = path.replacingOccurrences(of: "{listId}", with: listIdSafe)
        return path
    }

    var method: Moya.Method {
        return .get
    }

    var task: Task {
        // Formatting request parameters is tricky business because Moya (or Alamofire?) doesn't have the ability to format
        // each parameter individually. So we always format the value beforehand and then pass it into the url encoder
        let queryEncoder = URLQueryEncoder()
        queryEncoder.dateEncodingStrategy = .formatted(DateFormatter.iso8601Full)
        queryEncoder.encode(self.filters,
                            forKey: "filters",
                            explode: true,
                            isDeepObject: false)
        queryEncoder.encode(self.pageSize,
                            forKey: "pageSize",
                            explode: true,
                            isDeepObject: false)
        queryEncoder.encode(self.cursor,
                            forKey: "cursor",
                            explode: true,
                            isDeepObject: false)
        queryEncoder.encode(self.sort,
                            forKey: "sort",
                            explode: true,
                            isDeepObject: false)
        queryEncoder.encode(self.viewType,
                            forKey: "viewType",
                            explode: true,
                            isDeepObject: false)
        queryEncoder.encode(self.tabId,
                            forKey: "tabId",
                            explode: true,
                            isDeepObject: false)
        queryEncoder.encode(self.pageIndex,
                            forKey: "pageIndex",
                            explode: true,
                            isDeepObject: false)
        // We pass in empty parameters because they are encoded by URLQueryEncoder
        return .requestParameters(parameters: [:],
                                  encoding: queryEncoder)
    }

    var baseURL: URL {
        return Server.selectedServerForOperationName("ClientListsControllerFindOne").url
    }
}

extension ClientListsControllerFindOne: AccessTokenAuthorizable {
    var authorizationType: AuthorizationType? {
        return .bearer
    }
}

