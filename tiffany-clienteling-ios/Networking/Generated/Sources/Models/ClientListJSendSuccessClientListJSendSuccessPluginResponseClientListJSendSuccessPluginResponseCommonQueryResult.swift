/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct ClientListJSendSuccessClientListJSendSuccessPluginResponseClientListJSendSuccessPluginResponseCommonQueryResult: Codable, Equatable {

    let filters: FiltersClientList?
    let items: ClientListJSendSuccessClientListJSendSuccessPluginResponseClientListJSendSuccessPluginResponseCommonQueryResultClientListJSendSuccessPluginResponseCommonQueryResultClientListWithPagination
    let sort: Sort?

    enum CodingKeys: String, CodingKey {
        case filters = "filters"
        case items = "items"
        case sort = "sort"
    }

    init(filters: FiltersClientList? = nil, items: ClientListJSendSuccessClientListJSendSuccessPluginResponseClientListJSendSuccessPluginResponseCommonQueryResultClientListJSendSuccessPluginResponseCommonQueryResultClientListWithPagination, sort: Sort? = nil) {
        self.filters = filters
        self.items = items
        self.sort = sort
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.filters = try container.mkDecodeIfPresent(FiltersClientList.self, forKey: .filters)
        self.items = try container.mkDecode(ClientListJSendSuccessClientListJSendSuccessPluginResponseClientListJSendSuccessPluginResponseCommonQueryResultClientListJSendSuccessPluginResponseCommonQueryResultClientListWithPagination.self, forKey: .items)
        self.sort = try container.mkDecodeIfPresent(Sort.self, forKey: .sort)
    }
}
