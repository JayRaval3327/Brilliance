/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct UserInfo1: Codable, Equatable {

    let contact: UserInfoContact?
    let displayFields: [TypedValue]
    /// The HTML signature
    let signature: String?
    let store: UserInfoStore
    let stores: [UserInfoStore]?
    let user: User

    enum CodingKeys: String, CodingKey {
        case contact = "contact"
        case displayFields = "displayFields"
        case signature = "signature"
        case store = "store"
        case stores = "stores"
        case user = "user"
    }

    init(contact: UserInfoContact? = nil, displayFields: [TypedValue], signature: String? = nil, store: UserInfoStore, stores: [UserInfoStore]? = nil, user: User) {
        self.contact = contact
        self.displayFields = displayFields
        self.signature = signature
        self.store = store
        self.stores = stores
        self.user = user
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.contact = try container.mkDecodeIfPresent(UserInfoContact.self, forKey: .contact)
        self.displayFields = try container.mkDecode([TypedValue].self, forKey: .displayFields)
        self.signature = try container.mkDecodeIfPresent(String.self, forKey: .signature)
        self.store = try container.mkDecode(UserInfoStore.self, forKey: .store)
        self.stores = try container.mkDecodeIfPresent([UserInfoStore].self, forKey: .stores)
        self.user = try container.mkDecode(User.self, forKey: .user)
    }
}
