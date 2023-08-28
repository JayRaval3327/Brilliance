/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct ClientListFilters: Codable, Equatable {

    struct ClientListFiltersAdditionalClientInformation: Codable, Equatable {

        struct ClientListFiltersAdditionalClientInformationFields: Codable, Equatable {

            let freeText: ObjectFields?
            let hasInfo: ObjectFields?

            enum CodingKeys: String, CodingKey {
                case freeText = "freeText"
                case hasInfo = "has_Info"
            }

            init(freeText: ObjectFields? = nil, hasInfo: ObjectFields? = nil) {
                self.freeText = freeText
                self.hasInfo = hasInfo
            }

            init(from decoder: Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                self.freeText = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .freeText)
                self.hasInfo = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .hasInfo)
            }
        }

        let fieldApi: String?
        let fields: ClientListFiltersAdditionalClientInformationFields?
        let isActive: Bool?
        let isMulti: Bool?
        let label: String?
        let objectName: String?

        enum CodingKeys: String, CodingKey {
            case fieldApi = "fieldApi"
            case fields = "fields"
            case isActive = "isActive"
            case isMulti = "isMulti"
            case label = "label"
            case objectName = "objectName"
        }

        init(fieldApi: String? = nil, fields: ClientListFiltersAdditionalClientInformationFields? = nil, isActive: Bool? = nil, isMulti: Bool? = nil, label: String? = nil, objectName: String? = nil) {
            self.fieldApi = fieldApi
            self.fields = fields
            self.isActive = isActive
            self.isMulti = isMulti
            self.label = label
            self.objectName = objectName
        }

        init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.fieldApi = try container.mkDecodeIfPresent(String.self, forKey: .fieldApi)
            self.fields = try container.mkDecodeIfPresent(ClientListFiltersAdditionalClientInformationFields.self, forKey: .fields)
            self.isActive = try container.mkDecodeIfPresent(Bool.self, forKey: .isActive)
            self.isMulti = try container.mkDecodeIfPresent(Bool.self, forKey: .isMulti)
            self.label = try container.mkDecodeIfPresent(String.self, forKey: .label)
            self.objectName = try container.mkDecodeIfPresent(String.self, forKey: .objectName)
        }
    }

    struct ClientListFiltersClientContactInformation: Codable, Equatable {

        struct ClientListFiltersClientContactInformationFields: Codable, Equatable {

            let city: ObjectFields?
            let country: ObjectFields?
            let onlyPrimaryAdd: ObjectFields?
            let state: ObjectFields?
            let zip: ObjectFields?

            enum CodingKeys: String, CodingKey {
                case city = "city"
                case country = "country"
                case onlyPrimaryAdd = "onlyPrimaryAdd"
                case state = "state"
                case zip = "zip"
            }

            init(city: ObjectFields? = nil, country: ObjectFields? = nil, onlyPrimaryAdd: ObjectFields? = nil, state: ObjectFields? = nil, zip: ObjectFields? = nil) {
                self.city = city
                self.country = country
                self.onlyPrimaryAdd = onlyPrimaryAdd
                self.state = state
                self.zip = zip
            }

            init(from decoder: Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                self.city = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .city)
                self.country = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .country)
                self.onlyPrimaryAdd = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .onlyPrimaryAdd)
                self.state = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .state)
                self.zip = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .zip)
            }
        }

        let fieldApi: String?
        let fields: ClientListFiltersClientContactInformationFields?
        let isActive: Bool?
        let isMulti: Bool?
        let label: String?
        let objectName: String?

        enum CodingKeys: String, CodingKey {
            case fieldApi = "fieldApi"
            case fields = "fields"
            case isActive = "isActive"
            case isMulti = "isMulti"
            case label = "label"
            case objectName = "objectName"
        }

        init(fieldApi: String? = nil, fields: ClientListFiltersClientContactInformationFields? = nil, isActive: Bool? = nil, isMulti: Bool? = nil, label: String? = nil, objectName: String? = nil) {
            self.fieldApi = fieldApi
            self.fields = fields
            self.isActive = isActive
            self.isMulti = isMulti
            self.label = label
            self.objectName = objectName
        }

        init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.fieldApi = try container.mkDecodeIfPresent(String.self, forKey: .fieldApi)
            self.fields = try container.mkDecodeIfPresent(ClientListFiltersClientContactInformationFields.self, forKey: .fields)
            self.isActive = try container.mkDecodeIfPresent(Bool.self, forKey: .isActive)
            self.isMulti = try container.mkDecodeIfPresent(Bool.self, forKey: .isMulti)
            self.label = try container.mkDecodeIfPresent(String.self, forKey: .label)
            self.objectName = try container.mkDecodeIfPresent(String.self, forKey: .objectName)
        }
    }

    struct ClientListFiltersClientType: Codable, Equatable {

        struct ClientListFiltersClientTypeFields: Codable, Equatable {

            let clientTypes: ObjectFields?

            enum CodingKeys: String, CodingKey {
                case clientTypes = "clientTypes"
            }

            init(clientTypes: ObjectFields? = nil) {
                self.clientTypes = clientTypes
            }

            init(from decoder: Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                self.clientTypes = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .clientTypes)
            }
        }

        let fieldApi: String?
        let fields: ClientListFiltersClientTypeFields?
        let isActive: Bool?
        let isMulti: Bool?
        let label: String?
        let objectName: String?

        enum CodingKeys: String, CodingKey {
            case fieldApi = "fieldApi"
            case fields = "fields"
            case isActive = "isActive"
            case isMulti = "isMulti"
            case label = "label"
            case objectName = "objectName"
        }

        init(fieldApi: String? = nil, fields: ClientListFiltersClientTypeFields? = nil, isActive: Bool? = nil, isMulti: Bool? = nil, label: String? = nil, objectName: String? = nil) {
            self.fieldApi = fieldApi
            self.fields = fields
            self.isActive = isActive
            self.isMulti = isMulti
            self.label = label
            self.objectName = objectName
        }

        init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.fieldApi = try container.mkDecodeIfPresent(String.self, forKey: .fieldApi)
            self.fields = try container.mkDecodeIfPresent(ClientListFiltersClientTypeFields.self, forKey: .fields)
            self.isActive = try container.mkDecodeIfPresent(Bool.self, forKey: .isActive)
            self.isMulti = try container.mkDecodeIfPresent(Bool.self, forKey: .isMulti)
            self.label = try container.mkDecodeIfPresent(String.self, forKey: .label)
            self.objectName = try container.mkDecodeIfPresent(String.self, forKey: .objectName)
        }
    }

    struct ClientListFiltersGaisho: Codable, Equatable {

        struct ClientListFiltersGaishoFields: Codable, Equatable {

            let gaishoFlag: ObjectFields?

            enum CodingKeys: String, CodingKey {
                case gaishoFlag = "gaishoFlag"
            }

            init(gaishoFlag: ObjectFields? = nil) {
                self.gaishoFlag = gaishoFlag
            }

            init(from decoder: Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                self.gaishoFlag = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .gaishoFlag)
            }
        }

        let fieldApi: String?
        let fields: ClientListFiltersGaishoFields?
        let isActive: Bool?
        let isMulti: Bool?
        let label: String?
        let objectName: String?

        enum CodingKeys: String, CodingKey {
            case fieldApi = "fieldApi"
            case fields = "fields"
            case isActive = "isActive"
            case isMulti = "isMulti"
            case label = "label"
            case objectName = "objectName"
        }

        init(fieldApi: String? = nil, fields: ClientListFiltersGaishoFields? = nil, isActive: Bool? = nil, isMulti: Bool? = nil, label: String? = nil, objectName: String? = nil) {
            self.fieldApi = fieldApi
            self.fields = fields
            self.isActive = isActive
            self.isMulti = isMulti
            self.label = label
            self.objectName = objectName
        }

        init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.fieldApi = try container.mkDecodeIfPresent(String.self, forKey: .fieldApi)
            self.fields = try container.mkDecodeIfPresent(ClientListFiltersGaishoFields.self, forKey: .fields)
            self.isActive = try container.mkDecodeIfPresent(Bool.self, forKey: .isActive)
            self.isMulti = try container.mkDecodeIfPresent(Bool.self, forKey: .isMulti)
            self.label = try container.mkDecodeIfPresent(String.self, forKey: .label)
            self.objectName = try container.mkDecodeIfPresent(String.self, forKey: .objectName)
        }
    }

    struct ClientListFiltersHoliday: Codable, Equatable {

        struct ClientListFiltersHolidayFields: Codable, Equatable {

            let freeText: ObjectFields?
            let hasInfo: ObjectFields?
            let holidays: ObjectFields?

            enum CodingKeys: String, CodingKey {
                case freeText = "freeText"
                case hasInfo = "has_Info"
                case holidays = "holidays"
            }

            init(freeText: ObjectFields? = nil, hasInfo: ObjectFields? = nil, holidays: ObjectFields? = nil) {
                self.freeText = freeText
                self.hasInfo = hasInfo
                self.holidays = holidays
            }

            init(from decoder: Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                self.freeText = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .freeText)
                self.hasInfo = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .hasInfo)
                self.holidays = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .holidays)
            }
        }

        let fieldApi: String?
        let fields: ClientListFiltersHolidayFields?
        let isActive: Bool?
        let isMulti: Bool?
        let label: String?
        let objectName: String?

        enum CodingKeys: String, CodingKey {
            case fieldApi = "fieldApi"
            case fields = "fields"
            case isActive = "isActive"
            case isMulti = "isMulti"
            case label = "label"
            case objectName = "objectName"
        }

        init(fieldApi: String? = nil, fields: ClientListFiltersHolidayFields? = nil, isActive: Bool? = nil, isMulti: Bool? = nil, label: String? = nil, objectName: String? = nil) {
            self.fieldApi = fieldApi
            self.fields = fields
            self.isActive = isActive
            self.isMulti = isMulti
            self.label = label
            self.objectName = objectName
        }

        init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.fieldApi = try container.mkDecodeIfPresent(String.self, forKey: .fieldApi)
            self.fields = try container.mkDecodeIfPresent(ClientListFiltersHolidayFields.self, forKey: .fields)
            self.isActive = try container.mkDecodeIfPresent(Bool.self, forKey: .isActive)
            self.isMulti = try container.mkDecodeIfPresent(Bool.self, forKey: .isMulti)
            self.label = try container.mkDecodeIfPresent(String.self, forKey: .label)
            self.objectName = try container.mkDecodeIfPresent(String.self, forKey: .objectName)
        }
    }

    struct ClientListFiltersIncludeAllClients: Codable, Equatable {

        struct ClientListFiltersIncludeAllClientsFields: Codable, Equatable {

            let isIncludeAllClients: ObjectFields?

            enum CodingKeys: String, CodingKey {
                case isIncludeAllClients = "isIncludeAllClients"
            }

            init(isIncludeAllClients: ObjectFields? = nil) {
                self.isIncludeAllClients = isIncludeAllClients
            }

            init(from decoder: Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                self.isIncludeAllClients = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .isIncludeAllClients)
            }
        }

        let fieldApi: String?
        let fields: ClientListFiltersIncludeAllClientsFields?
        let isActive: Bool?
        let isMulti: Bool?
        let label: String?
        let objectName: String?

        enum CodingKeys: String, CodingKey {
            case fieldApi = "fieldApi"
            case fields = "fields"
            case isActive = "isActive"
            case isMulti = "isMulti"
            case label = "label"
            case objectName = "objectName"
        }

        init(fieldApi: String? = nil, fields: ClientListFiltersIncludeAllClientsFields? = nil, isActive: Bool? = nil, isMulti: Bool? = nil, label: String? = nil, objectName: String? = nil) {
            self.fieldApi = fieldApi
            self.fields = fields
            self.isActive = isActive
            self.isMulti = isMulti
            self.label = label
            self.objectName = objectName
        }

        init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.fieldApi = try container.mkDecodeIfPresent(String.self, forKey: .fieldApi)
            self.fields = try container.mkDecodeIfPresent(ClientListFiltersIncludeAllClientsFields.self, forKey: .fields)
            self.isActive = try container.mkDecodeIfPresent(Bool.self, forKey: .isActive)
            self.isMulti = try container.mkDecodeIfPresent(Bool.self, forKey: .isMulti)
            self.label = try container.mkDecodeIfPresent(String.self, forKey: .label)
            self.objectName = try container.mkDecodeIfPresent(String.self, forKey: .objectName)
        }
    }

    struct ClientListFiltersInterests: Codable, Equatable {

        struct ClientListFiltersInterestsFields: Codable, Equatable {

            let interestsSubTypes: ObjectFields?
            let interestsType: ObjectFields?
            let freeText: ObjectFields?
            let hasInfo: ObjectFields?

            enum CodingKeys: String, CodingKey {
                case interestsSubTypes = "Interests_Sub_Types"
                case interestsType = "Interests_Type"
                case freeText = "freeText"
                case hasInfo = "has_Info"
            }

            init(interestsSubTypes: ObjectFields? = nil, interestsType: ObjectFields? = nil, freeText: ObjectFields? = nil, hasInfo: ObjectFields? = nil) {
                self.interestsSubTypes = interestsSubTypes
                self.interestsType = interestsType
                self.freeText = freeText
                self.hasInfo = hasInfo
            }

            init(from decoder: Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                self.interestsSubTypes = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .interestsSubTypes)
                self.interestsType = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .interestsType)
                self.freeText = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .freeText)
                self.hasInfo = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .hasInfo)
            }
        }

        let fieldApi: String?
        let fields: ClientListFiltersInterestsFields?
        let isActive: Bool?
        let isMulti: Bool?
        let label: String?
        let objectName: String?

        enum CodingKeys: String, CodingKey {
            case fieldApi = "fieldApi"
            case fields = "fields"
            case isActive = "isActive"
            case isMulti = "isMulti"
            case label = "label"
            case objectName = "objectName"
        }

        init(fieldApi: String? = nil, fields: ClientListFiltersInterestsFields? = nil, isActive: Bool? = nil, isMulti: Bool? = nil, label: String? = nil, objectName: String? = nil) {
            self.fieldApi = fieldApi
            self.fields = fields
            self.isActive = isActive
            self.isMulti = isMulti
            self.label = label
            self.objectName = objectName
        }

        init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.fieldApi = try container.mkDecodeIfPresent(String.self, forKey: .fieldApi)
            self.fields = try container.mkDecodeIfPresent(ClientListFiltersInterestsFields.self, forKey: .fields)
            self.isActive = try container.mkDecodeIfPresent(Bool.self, forKey: .isActive)
            self.isMulti = try container.mkDecodeIfPresent(Bool.self, forKey: .isMulti)
            self.label = try container.mkDecodeIfPresent(String.self, forKey: .label)
            self.objectName = try container.mkDecodeIfPresent(String.self, forKey: .objectName)
        }
    }

    struct ClientListFiltersLapsed: Codable, Equatable {

        struct ClientListFiltersLapsedFields: Codable, Equatable {

            let lapsing: ObjectFields?

            enum CodingKeys: String, CodingKey {
                case lapsing = "lapsing"
            }

            init(lapsing: ObjectFields? = nil) {
                self.lapsing = lapsing
            }

            init(from decoder: Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                self.lapsing = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .lapsing)
            }
        }

        let fieldApi: String?
        let fields: ClientListFiltersLapsedFields?
        let isActive: Bool?
        let isMulti: Bool?
        let label: String?
        let objectName: String?

        enum CodingKeys: String, CodingKey {
            case fieldApi = "fieldApi"
            case fields = "fields"
            case isActive = "isActive"
            case isMulti = "isMulti"
            case label = "label"
            case objectName = "objectName"
        }

        init(fieldApi: String? = nil, fields: ClientListFiltersLapsedFields? = nil, isActive: Bool? = nil, isMulti: Bool? = nil, label: String? = nil, objectName: String? = nil) {
            self.fieldApi = fieldApi
            self.fields = fields
            self.isActive = isActive
            self.isMulti = isMulti
            self.label = label
            self.objectName = objectName
        }

        init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.fieldApi = try container.mkDecodeIfPresent(String.self, forKey: .fieldApi)
            self.fields = try container.mkDecodeIfPresent(ClientListFiltersLapsedFields.self, forKey: .fields)
            self.isActive = try container.mkDecodeIfPresent(Bool.self, forKey: .isActive)
            self.isMulti = try container.mkDecodeIfPresent(Bool.self, forKey: .isMulti)
            self.label = try container.mkDecodeIfPresent(String.self, forKey: .label)
            self.objectName = try container.mkDecodeIfPresent(String.self, forKey: .objectName)
        }
    }

    struct ClientListFiltersLastContacted: Codable, Equatable {

        struct ClientListFiltersLastContactedFields: Codable, Equatable {

            let contactDateFrom: ObjectFields?
            let contactDateTo: ObjectFields?
            let isContacted: ObjectFields?

            enum CodingKeys: String, CodingKey {
                case contactDateFrom = "ContactDateFrom"
                case contactDateTo = "ContactDateTo"
                case isContacted = "isContacted"
            }

            init(contactDateFrom: ObjectFields? = nil, contactDateTo: ObjectFields? = nil, isContacted: ObjectFields? = nil) {
                self.contactDateFrom = contactDateFrom
                self.contactDateTo = contactDateTo
                self.isContacted = isContacted
            }

            init(from decoder: Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                self.contactDateFrom = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .contactDateFrom)
                self.contactDateTo = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .contactDateTo)
                self.isContacted = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .isContacted)
            }
        }

        let fieldApi: String?
        let fields: ClientListFiltersLastContactedFields?
        let isActive: Bool?
        let isMulti: Bool?
        let label: String?
        let objectName: String?

        enum CodingKeys: String, CodingKey {
            case fieldApi = "fieldApi"
            case fields = "fields"
            case isActive = "isActive"
            case isMulti = "isMulti"
            case label = "label"
            case objectName = "objectName"
        }

        init(fieldApi: String? = nil, fields: ClientListFiltersLastContactedFields? = nil, isActive: Bool? = nil, isMulti: Bool? = nil, label: String? = nil, objectName: String? = nil) {
            self.fieldApi = fieldApi
            self.fields = fields
            self.isActive = isActive
            self.isMulti = isMulti
            self.label = label
            self.objectName = objectName
        }

        init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.fieldApi = try container.mkDecodeIfPresent(String.self, forKey: .fieldApi)
            self.fields = try container.mkDecodeIfPresent(ClientListFiltersLastContactedFields.self, forKey: .fields)
            self.isActive = try container.mkDecodeIfPresent(Bool.self, forKey: .isActive)
            self.isMulti = try container.mkDecodeIfPresent(Bool.self, forKey: .isMulti)
            self.label = try container.mkDecodeIfPresent(String.self, forKey: .label)
            self.objectName = try container.mkDecodeIfPresent(String.self, forKey: .objectName)
        }
    }

    struct ClientListFiltersMerchandisePreference: Codable, Equatable {

        struct ClientListFiltersMerchandisePreferenceFields: Codable, Equatable {

            let isAnd: IsAndField?
            let preferenceSubTypes: ObjectFields?
            let preferenceType: ObjectFields?
            let freeText: ObjectFields?
            let hasInfo: ObjectFields?

            enum CodingKeys: String, CodingKey {
                case isAnd = "IsAnd"
                case preferenceSubTypes = "Preference_Sub_Types"
                case preferenceType = "Preference_Type"
                case freeText = "freeText"
                case hasInfo = "has_Info"
            }

            init(isAnd: IsAndField? = nil, preferenceSubTypes: ObjectFields? = nil, preferenceType: ObjectFields? = nil, freeText: ObjectFields? = nil, hasInfo: ObjectFields? = nil) {
                self.isAnd = isAnd
                self.preferenceSubTypes = preferenceSubTypes
                self.preferenceType = preferenceType
                self.freeText = freeText
                self.hasInfo = hasInfo
            }

            init(from decoder: Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                self.isAnd = try container.mkDecodeIfPresent(IsAndField.self, forKey: .isAnd)
                self.preferenceSubTypes = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .preferenceSubTypes)
                self.preferenceType = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .preferenceType)
                self.freeText = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .freeText)
                self.hasInfo = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .hasInfo)
            }
        }

        let fieldApi: String?
        let fields: ClientListFiltersMerchandisePreferenceFields?
        let isActive: Bool?
        let isMulti: Bool?
        let label: String?
        let objectName: String?

        enum CodingKeys: String, CodingKey {
            case fieldApi = "fieldApi"
            case fields = "fields"
            case isActive = "isActive"
            case isMulti = "isMulti"
            case label = "label"
            case objectName = "objectName"
        }

        init(fieldApi: String? = nil, fields: ClientListFiltersMerchandisePreferenceFields? = nil, isActive: Bool? = nil, isMulti: Bool? = nil, label: String? = nil, objectName: String? = nil) {
            self.fieldApi = fieldApi
            self.fields = fields
            self.isActive = isActive
            self.isMulti = isMulti
            self.label = label
            self.objectName = objectName
        }

        init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.fieldApi = try container.mkDecodeIfPresent(String.self, forKey: .fieldApi)
            self.fields = try container.mkDecodeIfPresent(ClientListFiltersMerchandisePreferenceFields.self, forKey: .fields)
            self.isActive = try container.mkDecodeIfPresent(Bool.self, forKey: .isActive)
            self.isMulti = try container.mkDecodeIfPresent(Bool.self, forKey: .isMulti)
            self.label = try container.mkDecodeIfPresent(String.self, forKey: .label)
            self.objectName = try container.mkDecodeIfPresent(String.self, forKey: .objectName)
        }
    }

    struct ClientListFiltersProfession: Codable, Equatable {

        struct ClientListFiltersProfessionFields: Codable, Equatable {

            let professionType: ObjectFields?
            let freeText: ObjectFields?
            let hasInfo: ObjectFields?

            enum CodingKeys: String, CodingKey {
                case professionType = "Profession_Type"
                case freeText = "freeText"
                case hasInfo = "has_Info"
            }

            init(professionType: ObjectFields? = nil, freeText: ObjectFields? = nil, hasInfo: ObjectFields? = nil) {
                self.professionType = professionType
                self.freeText = freeText
                self.hasInfo = hasInfo
            }

            init(from decoder: Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                self.professionType = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .professionType)
                self.freeText = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .freeText)
                self.hasInfo = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .hasInfo)
            }
        }

        let fieldApi: String?
        let fields: ClientListFiltersProfessionFields?
        let isActive: Bool?
        let isMulti: Bool?
        let label: String?
        let objectName: String?

        enum CodingKeys: String, CodingKey {
            case fieldApi = "fieldApi"
            case fields = "fields"
            case isActive = "isActive"
            case isMulti = "isMulti"
            case label = "label"
            case objectName = "objectName"
        }

        init(fieldApi: String? = nil, fields: ClientListFiltersProfessionFields? = nil, isActive: Bool? = nil, isMulti: Bool? = nil, label: String? = nil, objectName: String? = nil) {
            self.fieldApi = fieldApi
            self.fields = fields
            self.isActive = isActive
            self.isMulti = isMulti
            self.label = label
            self.objectName = objectName
        }

        init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.fieldApi = try container.mkDecodeIfPresent(String.self, forKey: .fieldApi)
            self.fields = try container.mkDecodeIfPresent(ClientListFiltersProfessionFields.self, forKey: .fields)
            self.isActive = try container.mkDecodeIfPresent(Bool.self, forKey: .isActive)
            self.isMulti = try container.mkDecodeIfPresent(Bool.self, forKey: .isMulti)
            self.label = try container.mkDecodeIfPresent(String.self, forKey: .label)
            self.objectName = try container.mkDecodeIfPresent(String.self, forKey: .objectName)
        }
    }

    struct ClientListFiltersPurchaseHistoryPatterns: Codable, Equatable {

        struct ClientListFiltersPurchaseHistoryPatternsFields: Codable, Equatable {

            let numberOfTransactionFrom: ObjectFields?
            let numberOfTransactionTo: ObjectFields?
            let orderCurrencyFrom: ObjectFields?
            let orderCurrencyTo: ObjectFields?
            let orderDateFrom: ObjectFields?
            let orderDateTo: ObjectFields?
            let productDepartment: ObjectFields?

            enum CodingKeys: String, CodingKey {
                case numberOfTransactionFrom = "Number_Of_Transaction_From"
                case numberOfTransactionTo = "Number_Of_Transaction_To"
                case orderCurrencyFrom = "Order_Currency_From"
                case orderCurrencyTo = "Order_Currency_To"
                case orderDateFrom = "Order_Date_From"
                case orderDateTo = "Order_Date_To"
                case productDepartment = "productDepartment"
            }

            init(numberOfTransactionFrom: ObjectFields? = nil, numberOfTransactionTo: ObjectFields? = nil, orderCurrencyFrom: ObjectFields? = nil, orderCurrencyTo: ObjectFields? = nil, orderDateFrom: ObjectFields? = nil, orderDateTo: ObjectFields? = nil, productDepartment: ObjectFields? = nil) {
                self.numberOfTransactionFrom = numberOfTransactionFrom
                self.numberOfTransactionTo = numberOfTransactionTo
                self.orderCurrencyFrom = orderCurrencyFrom
                self.orderCurrencyTo = orderCurrencyTo
                self.orderDateFrom = orderDateFrom
                self.orderDateTo = orderDateTo
                self.productDepartment = productDepartment
            }

            init(from decoder: Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                self.numberOfTransactionFrom = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .numberOfTransactionFrom)
                self.numberOfTransactionTo = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .numberOfTransactionTo)
                self.orderCurrencyFrom = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .orderCurrencyFrom)
                self.orderCurrencyTo = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .orderCurrencyTo)
                self.orderDateFrom = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .orderDateFrom)
                self.orderDateTo = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .orderDateTo)
                self.productDepartment = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .productDepartment)
            }
        }

        let fieldApi: String?
        let fields: ClientListFiltersPurchaseHistoryPatternsFields?
        let isActive: Bool?
        let isMulti: Bool?
        let label: String?
        let objectName: String?

        enum CodingKeys: String, CodingKey {
            case fieldApi = "fieldApi"
            case fields = "fields"
            case isActive = "isActive"
            case isMulti = "isMulti"
            case label = "label"
            case objectName = "objectName"
        }

        init(fieldApi: String? = nil, fields: ClientListFiltersPurchaseHistoryPatternsFields? = nil, isActive: Bool? = nil, isMulti: Bool? = nil, label: String? = nil, objectName: String? = nil) {
            self.fieldApi = fieldApi
            self.fields = fields
            self.isActive = isActive
            self.isMulti = isMulti
            self.label = label
            self.objectName = objectName
        }

        init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.fieldApi = try container.mkDecodeIfPresent(String.self, forKey: .fieldApi)
            self.fields = try container.mkDecodeIfPresent(ClientListFiltersPurchaseHistoryPatternsFields.self, forKey: .fields)
            self.isActive = try container.mkDecodeIfPresent(Bool.self, forKey: .isActive)
            self.isMulti = try container.mkDecodeIfPresent(Bool.self, forKey: .isMulti)
            self.label = try container.mkDecodeIfPresent(String.self, forKey: .label)
            self.objectName = try container.mkDecodeIfPresent(String.self, forKey: .objectName)
        }
    }

    struct ClientListFiltersSpecialDates: Codable, Equatable {

        struct ClientListFiltersSpecialDatesFields: Codable, Equatable {

            let specialDateFrom: ObjectFields?
            let specialDateIncludeYear: ObjectFields?
            let specialDateTo: ObjectFields?
            let upcomingSpecialDate: ObjectFields?
            let freeText: ObjectFields?
            let hasInfo: ObjectFields?
            let specialDates: ObjectFields?

            enum CodingKeys: String, CodingKey {
                case specialDateFrom = "SpecialDateFrom"
                case specialDateIncludeYear = "SpecialDateIncludeYear"
                case specialDateTo = "SpecialDateTo"
                case upcomingSpecialDate = "UpcomingSpecialDate"
                case freeText = "freeText"
                case hasInfo = "has_Info"
                case specialDates = "specialDates"
            }

            init(specialDateFrom: ObjectFields? = nil, specialDateIncludeYear: ObjectFields? = nil, specialDateTo: ObjectFields? = nil, upcomingSpecialDate: ObjectFields? = nil, freeText: ObjectFields? = nil, hasInfo: ObjectFields? = nil, specialDates: ObjectFields? = nil) {
                self.specialDateFrom = specialDateFrom
                self.specialDateIncludeYear = specialDateIncludeYear
                self.specialDateTo = specialDateTo
                self.upcomingSpecialDate = upcomingSpecialDate
                self.freeText = freeText
                self.hasInfo = hasInfo
                self.specialDates = specialDates
            }

            init(from decoder: Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                self.specialDateFrom = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .specialDateFrom)
                self.specialDateIncludeYear = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .specialDateIncludeYear)
                self.specialDateTo = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .specialDateTo)
                self.upcomingSpecialDate = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .upcomingSpecialDate)
                self.freeText = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .freeText)
                self.hasInfo = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .hasInfo)
                self.specialDates = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .specialDates)
            }
        }

        let fieldApi: String?
        let fields: ClientListFiltersSpecialDatesFields?
        let isActive: Bool?
        let isMulti: Bool?
        let label: String?
        let objectName: String?

        enum CodingKeys: String, CodingKey {
            case fieldApi = "fieldApi"
            case fields = "fields"
            case isActive = "isActive"
            case isMulti = "isMulti"
            case label = "label"
            case objectName = "objectName"
        }

        init(fieldApi: String? = nil, fields: ClientListFiltersSpecialDatesFields? = nil, isActive: Bool? = nil, isMulti: Bool? = nil, label: String? = nil, objectName: String? = nil) {
            self.fieldApi = fieldApi
            self.fields = fields
            self.isActive = isActive
            self.isMulti = isMulti
            self.label = label
            self.objectName = objectName
        }

        init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.fieldApi = try container.mkDecodeIfPresent(String.self, forKey: .fieldApi)
            self.fields = try container.mkDecodeIfPresent(ClientListFiltersSpecialDatesFields.self, forKey: .fields)
            self.isActive = try container.mkDecodeIfPresent(Bool.self, forKey: .isActive)
            self.isMulti = try container.mkDecodeIfPresent(Bool.self, forKey: .isMulti)
            self.label = try container.mkDecodeIfPresent(String.self, forKey: .label)
            self.objectName = try container.mkDecodeIfPresent(String.self, forKey: .objectName)
        }
    }

    struct ClientListFiltersTRLevel: Codable, Equatable {

        struct ClientListFiltersTRLevelFields: Codable, Equatable {

            let trLevels: ObjectFields?

            enum CodingKeys: String, CodingKey {
                case trLevels = "trLevels"
            }

            init(trLevels: ObjectFields? = nil) {
                self.trLevels = trLevels
            }

            init(from decoder: Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                self.trLevels = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .trLevels)
            }
        }

        let fieldApi: String?
        let fields: ClientListFiltersTRLevelFields?
        let isActive: Bool?
        let isMulti: Bool?
        let label: String?
        let objectName: String?

        enum CodingKeys: String, CodingKey {
            case fieldApi = "fieldApi"
            case fields = "fields"
            case isActive = "isActive"
            case isMulti = "isMulti"
            case label = "label"
            case objectName = "objectName"
        }

        init(fieldApi: String? = nil, fields: ClientListFiltersTRLevelFields? = nil, isActive: Bool? = nil, isMulti: Bool? = nil, label: String? = nil, objectName: String? = nil) {
            self.fieldApi = fieldApi
            self.fields = fields
            self.isActive = isActive
            self.isMulti = isMulti
            self.label = label
            self.objectName = objectName
        }

        init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.fieldApi = try container.mkDecodeIfPresent(String.self, forKey: .fieldApi)
            self.fields = try container.mkDecodeIfPresent(ClientListFiltersTRLevelFields.self, forKey: .fields)
            self.isActive = try container.mkDecodeIfPresent(Bool.self, forKey: .isActive)
            self.isMulti = try container.mkDecodeIfPresent(Bool.self, forKey: .isMulti)
            self.label = try container.mkDecodeIfPresent(String.self, forKey: .label)
            self.objectName = try container.mkDecodeIfPresent(String.self, forKey: .objectName)
        }
    }

    struct ClientListFiltersThankYou: Codable, Equatable {

        struct ClientListFiltersThankYouFields: Codable, Equatable {

            let days: ObjectFields?

            enum CodingKeys: String, CodingKey {
                case days = "days"
            }

            init(days: ObjectFields? = nil) {
                self.days = days
            }

            init(from decoder: Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                self.days = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .days)
            }
        }

        let fieldApi: String?
        let fields: ClientListFiltersThankYouFields?
        let isActive: Bool?
        let isMulti: Bool?
        let label: String?
        let objectName: String?

        enum CodingKeys: String, CodingKey {
            case fieldApi = "fieldApi"
            case fields = "fields"
            case isActive = "isActive"
            case isMulti = "isMulti"
            case label = "label"
            case objectName = "objectName"
        }

        init(fieldApi: String? = nil, fields: ClientListFiltersThankYouFields? = nil, isActive: Bool? = nil, isMulti: Bool? = nil, label: String? = nil, objectName: String? = nil) {
            self.fieldApi = fieldApi
            self.fields = fields
            self.isActive = isActive
            self.isMulti = isMulti
            self.label = label
            self.objectName = objectName
        }

        init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.fieldApi = try container.mkDecodeIfPresent(String.self, forKey: .fieldApi)
            self.fields = try container.mkDecodeIfPresent(ClientListFiltersThankYouFields.self, forKey: .fields)
            self.isActive = try container.mkDecodeIfPresent(Bool.self, forKey: .isActive)
            self.isMulti = try container.mkDecodeIfPresent(Bool.self, forKey: .isMulti)
            self.label = try container.mkDecodeIfPresent(String.self, forKey: .label)
            self.objectName = try container.mkDecodeIfPresent(String.self, forKey: .objectName)
        }
    }

    struct ClientListFiltersWasCICCompleted: Codable, Equatable {

        struct ClientListFiltersWasCICCompletedFields: Codable, Equatable {

            let hasOptedOutSolicit: ObjectFields?

            enum CodingKeys: String, CodingKey {
                case hasOptedOutSolicit = "HasOptedOutSolicit"
            }

            init(hasOptedOutSolicit: ObjectFields? = nil) {
                self.hasOptedOutSolicit = hasOptedOutSolicit
            }

            init(from decoder: Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                self.hasOptedOutSolicit = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .hasOptedOutSolicit)
            }
        }

        let fieldApi: String?
        let fields: ClientListFiltersWasCICCompletedFields?
        let isActive: Bool?
        let isMulti: Bool?
        let label: String?
        let objectName: String?

        enum CodingKeys: String, CodingKey {
            case fieldApi = "fieldApi"
            case fields = "fields"
            case isActive = "isActive"
            case isMulti = "isMulti"
            case label = "label"
            case objectName = "objectName"
        }

        init(fieldApi: String? = nil, fields: ClientListFiltersWasCICCompletedFields? = nil, isActive: Bool? = nil, isMulti: Bool? = nil, label: String? = nil, objectName: String? = nil) {
            self.fieldApi = fieldApi
            self.fields = fields
            self.isActive = isActive
            self.isMulti = isMulti
            self.label = label
            self.objectName = objectName
        }

        init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.fieldApi = try container.mkDecodeIfPresent(String.self, forKey: .fieldApi)
            self.fields = try container.mkDecodeIfPresent(ClientListFiltersWasCICCompletedFields.self, forKey: .fields)
            self.isActive = try container.mkDecodeIfPresent(Bool.self, forKey: .isActive)
            self.isMulti = try container.mkDecodeIfPresent(Bool.self, forKey: .isMulti)
            self.label = try container.mkDecodeIfPresent(String.self, forKey: .label)
            self.objectName = try container.mkDecodeIfPresent(String.self, forKey: .objectName)
        }
    }

    struct ClientListFiltersEvents: Codable, Equatable {

        struct ClientListFiltersEventsFields: Codable, Equatable {

            let evDateFrom: ObjectFields?
            let evDateTo: ObjectFields?
            let status: ObjectFields?
            let types: ObjectFields?

            enum CodingKeys: String, CodingKey {
                case evDateFrom = "evDateFrom"
                case evDateTo = "evDateTo"
                case status = "status"
                case types = "types"
            }

            init(evDateFrom: ObjectFields? = nil, evDateTo: ObjectFields? = nil, status: ObjectFields? = nil, types: ObjectFields? = nil) {
                self.evDateFrom = evDateFrom
                self.evDateTo = evDateTo
                self.status = status
                self.types = types
            }

            init(from decoder: Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                self.evDateFrom = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .evDateFrom)
                self.evDateTo = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .evDateTo)
                self.status = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .status)
                self.types = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .types)
            }
        }

        let fieldApi: String?
        let fields: ClientListFiltersEventsFields?
        let isActive: Bool?
        let isMulti: Bool?
        let label: String?
        let objectName: String?

        enum CodingKeys: String, CodingKey {
            case fieldApi = "fieldApi"
            case fields = "fields"
            case isActive = "isActive"
            case isMulti = "isMulti"
            case label = "label"
            case objectName = "objectName"
        }

        init(fieldApi: String? = nil, fields: ClientListFiltersEventsFields? = nil, isActive: Bool? = nil, isMulti: Bool? = nil, label: String? = nil, objectName: String? = nil) {
            self.fieldApi = fieldApi
            self.fields = fields
            self.isActive = isActive
            self.isMulti = isMulti
            self.label = label
            self.objectName = objectName
        }

        init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.fieldApi = try container.mkDecodeIfPresent(String.self, forKey: .fieldApi)
            self.fields = try container.mkDecodeIfPresent(ClientListFiltersEventsFields.self, forKey: .fields)
            self.isActive = try container.mkDecodeIfPresent(Bool.self, forKey: .isActive)
            self.isMulti = try container.mkDecodeIfPresent(Bool.self, forKey: .isMulti)
            self.label = try container.mkDecodeIfPresent(String.self, forKey: .label)
            self.objectName = try container.mkDecodeIfPresent(String.self, forKey: .objectName)
        }
    }

    struct ClientListFiltersOpportunities: Codable, Equatable {

        struct ClientListFiltersOpportunitiesFields: Codable, Equatable {

            let oppDateFrom: ObjectFields?
            let oppDateTo: ObjectFields?
            let oppSpentFrom: ObjectFields?
            let oppSpentTo: ObjectFields?
            let stage: ObjectFields?
            let types: ObjectFields?

            enum CodingKeys: String, CodingKey {
                case oppDateFrom = "oppDateFrom"
                case oppDateTo = "oppDateTo"
                case oppSpentFrom = "oppSpentFrom"
                case oppSpentTo = "oppSpentTo"
                case stage = "stage"
                case types = "types"
            }

            init(oppDateFrom: ObjectFields? = nil, oppDateTo: ObjectFields? = nil, oppSpentFrom: ObjectFields? = nil, oppSpentTo: ObjectFields? = nil, stage: ObjectFields? = nil, types: ObjectFields? = nil) {
                self.oppDateFrom = oppDateFrom
                self.oppDateTo = oppDateTo
                self.oppSpentFrom = oppSpentFrom
                self.oppSpentTo = oppSpentTo
                self.stage = stage
                self.types = types
            }

            init(from decoder: Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                self.oppDateFrom = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .oppDateFrom)
                self.oppDateTo = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .oppDateTo)
                self.oppSpentFrom = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .oppSpentFrom)
                self.oppSpentTo = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .oppSpentTo)
                self.stage = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .stage)
                self.types = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .types)
            }
        }

        let fieldApi: String?
        let fields: ClientListFiltersOpportunitiesFields?
        let isActive: Bool?
        let isMulti: Bool?
        let label: String?
        let objectName: String?

        enum CodingKeys: String, CodingKey {
            case fieldApi = "fieldApi"
            case fields = "fields"
            case isActive = "isActive"
            case isMulti = "isMulti"
            case label = "label"
            case objectName = "objectName"
        }

        init(fieldApi: String? = nil, fields: ClientListFiltersOpportunitiesFields? = nil, isActive: Bool? = nil, isMulti: Bool? = nil, label: String? = nil, objectName: String? = nil) {
            self.fieldApi = fieldApi
            self.fields = fields
            self.isActive = isActive
            self.isMulti = isMulti
            self.label = label
            self.objectName = objectName
        }

        init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.fieldApi = try container.mkDecodeIfPresent(String.self, forKey: .fieldApi)
            self.fields = try container.mkDecodeIfPresent(ClientListFiltersOpportunitiesFields.self, forKey: .fields)
            self.isActive = try container.mkDecodeIfPresent(Bool.self, forKey: .isActive)
            self.isMulti = try container.mkDecodeIfPresent(Bool.self, forKey: .isMulti)
            self.label = try container.mkDecodeIfPresent(String.self, forKey: .label)
            self.objectName = try container.mkDecodeIfPresent(String.self, forKey: .objectName)
        }
    }

    struct ClientListFiltersSegment10k: Codable, Equatable {

        struct ClientListFiltersSegment10kFields: Codable, Equatable {

            let segment10kflag: ObjectFields?

            enum CodingKeys: String, CodingKey {
                case segment10kflag = "segment10kflag"
            }

            init(segment10kflag: ObjectFields? = nil) {
                self.segment10kflag = segment10kflag
            }

            init(from decoder: Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                self.segment10kflag = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .segment10kflag)
            }
        }

        let fieldApi: String?
        let fields: ClientListFiltersSegment10kFields?
        let isActive: Bool?
        let isMulti: Bool?
        let label: String?
        let objectName: String?

        enum CodingKeys: String, CodingKey {
            case fieldApi = "fieldApi"
            case fields = "fields"
            case isActive = "isActive"
            case isMulti = "isMulti"
            case label = "label"
            case objectName = "objectName"
        }

        init(fieldApi: String? = nil, fields: ClientListFiltersSegment10kFields? = nil, isActive: Bool? = nil, isMulti: Bool? = nil, label: String? = nil, objectName: String? = nil) {
            self.fieldApi = fieldApi
            self.fields = fields
            self.isActive = isActive
            self.isMulti = isMulti
            self.label = label
            self.objectName = objectName
        }

        init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.fieldApi = try container.mkDecodeIfPresent(String.self, forKey: .fieldApi)
            self.fields = try container.mkDecodeIfPresent(ClientListFiltersSegment10kFields.self, forKey: .fields)
            self.isActive = try container.mkDecodeIfPresent(Bool.self, forKey: .isActive)
            self.isMulti = try container.mkDecodeIfPresent(Bool.self, forKey: .isMulti)
            self.label = try container.mkDecodeIfPresent(String.self, forKey: .label)
            self.objectName = try container.mkDecodeIfPresent(String.self, forKey: .objectName)
        }
    }

    struct ClientListFiltersSpendLevel: Codable, Equatable {

        struct ClientListFiltersSpendLevelFields: Codable, Equatable {

            let currencyFrom: ObjectFields?
            let currencyTo: ObjectFields?
            let type: ObjectFields?

            enum CodingKeys: String, CodingKey {
                case currencyFrom = "Currency_From"
                case currencyTo = "Currency_To"
                case type = "Type"
            }

            init(currencyFrom: ObjectFields? = nil, currencyTo: ObjectFields? = nil, type: ObjectFields? = nil) {
                self.currencyFrom = currencyFrom
                self.currencyTo = currencyTo
                self.type = type
            }

            init(from decoder: Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                self.currencyFrom = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .currencyFrom)
                self.currencyTo = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .currencyTo)
                self.type = try container.mkDecodeIfPresent(ObjectFields.self, forKey: .type)
            }
        }

        let fieldApi: String?
        let fields: ClientListFiltersSpendLevelFields?
        let isActive: Bool?
        let isMulti: Bool?
        let label: String?
        let objectName: String?

        enum CodingKeys: String, CodingKey {
            case fieldApi = "fieldApi"
            case fields = "fields"
            case isActive = "isActive"
            case isMulti = "isMulti"
            case label = "label"
            case objectName = "objectName"
        }

        init(fieldApi: String? = nil, fields: ClientListFiltersSpendLevelFields? = nil, isActive: Bool? = nil, isMulti: Bool? = nil, label: String? = nil, objectName: String? = nil) {
            self.fieldApi = fieldApi
            self.fields = fields
            self.isActive = isActive
            self.isMulti = isMulti
            self.label = label
            self.objectName = objectName
        }

        init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.fieldApi = try container.mkDecodeIfPresent(String.self, forKey: .fieldApi)
            self.fields = try container.mkDecodeIfPresent(ClientListFiltersSpendLevelFields.self, forKey: .fields)
            self.isActive = try container.mkDecodeIfPresent(Bool.self, forKey: .isActive)
            self.isMulti = try container.mkDecodeIfPresent(Bool.self, forKey: .isMulti)
            self.label = try container.mkDecodeIfPresent(String.self, forKey: .label)
            self.objectName = try container.mkDecodeIfPresent(String.self, forKey: .objectName)
        }
    }

    let additionalClientInformation: ClientListFiltersAdditionalClientInformation?
    let clientContactInformation: ClientListFiltersClientContactInformation?
    let clientType: ClientListFiltersClientType?
    let gaisho: ClientListFiltersGaisho?
    let holiday: ClientListFiltersHoliday?
    let includeAllClients: ClientListFiltersIncludeAllClients?
    let interests: ClientListFiltersInterests?
    let lapsed: ClientListFiltersLapsed?
    let lastContacted: ClientListFiltersLastContacted?
    let merchandisePreference: ClientListFiltersMerchandisePreference?
    let profession: ClientListFiltersProfession?
    let purchaseHistoryPatterns: ClientListFiltersPurchaseHistoryPatterns?
    let specialDates: ClientListFiltersSpecialDates?
    let tRLevel: ClientListFiltersTRLevel?
    let thankYou: ClientListFiltersThankYou?
    let wasCICCompleted: ClientListFiltersWasCICCompleted?
    let events: ClientListFiltersEvents?
    let opportunities: ClientListFiltersOpportunities?
    let segment10k: ClientListFiltersSegment10k?
    let spendLevel: ClientListFiltersSpendLevel?

    enum CodingKeys: String, CodingKey {
        case additionalClientInformation = "AdditionalClientInformation"
        case clientContactInformation = "ClientContactInformation"
        case clientType = "ClientType"
        case gaisho = "Gaisho"
        case holiday = "Holiday"
        case includeAllClients = "IncludeAllClients"
        case interests = "Interests"
        case lapsed = "Lapsed"
        case lastContacted = "LastContacted"
        case merchandisePreference = "MerchandisePreference"
        case profession = "Profession"
        case purchaseHistoryPatterns = "PurchaseHistoryPatterns"
        case specialDates = "SpecialDates"
        case tRLevel = "TRLevel"
        case thankYou = "ThankYou"
        case wasCICCompleted = "WasCICCompleted"
        case events = "events"
        case opportunities = "opportunities"
        case segment10k = "segment10k"
        case spendLevel = "spendLevel"
    }

    init(additionalClientInformation: ClientListFiltersAdditionalClientInformation? = nil, clientContactInformation: ClientListFiltersClientContactInformation? = nil, clientType: ClientListFiltersClientType? = nil, gaisho: ClientListFiltersGaisho? = nil, holiday: ClientListFiltersHoliday? = nil, includeAllClients: ClientListFiltersIncludeAllClients? = nil, interests: ClientListFiltersInterests? = nil, lapsed: ClientListFiltersLapsed? = nil, lastContacted: ClientListFiltersLastContacted? = nil, merchandisePreference: ClientListFiltersMerchandisePreference? = nil, profession: ClientListFiltersProfession? = nil, purchaseHistoryPatterns: ClientListFiltersPurchaseHistoryPatterns? = nil, specialDates: ClientListFiltersSpecialDates? = nil, tRLevel: ClientListFiltersTRLevel? = nil, thankYou: ClientListFiltersThankYou? = nil, wasCICCompleted: ClientListFiltersWasCICCompleted? = nil, events: ClientListFiltersEvents? = nil, opportunities: ClientListFiltersOpportunities? = nil, segment10k: ClientListFiltersSegment10k? = nil, spendLevel: ClientListFiltersSpendLevel? = nil) {
        self.additionalClientInformation = additionalClientInformation
        self.clientContactInformation = clientContactInformation
        self.clientType = clientType
        self.gaisho = gaisho
        self.holiday = holiday
        self.includeAllClients = includeAllClients
        self.interests = interests
        self.lapsed = lapsed
        self.lastContacted = lastContacted
        self.merchandisePreference = merchandisePreference
        self.profession = profession
        self.purchaseHistoryPatterns = purchaseHistoryPatterns
        self.specialDates = specialDates
        self.tRLevel = tRLevel
        self.thankYou = thankYou
        self.wasCICCompleted = wasCICCompleted
        self.events = events
        self.opportunities = opportunities
        self.segment10k = segment10k
        self.spendLevel = spendLevel
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.additionalClientInformation = try container.mkDecodeIfPresent(ClientListFiltersAdditionalClientInformation.self, forKey: .additionalClientInformation)
        self.clientContactInformation = try container.mkDecodeIfPresent(ClientListFiltersClientContactInformation.self, forKey: .clientContactInformation)
        self.clientType = try container.mkDecodeIfPresent(ClientListFiltersClientType.self, forKey: .clientType)
        self.gaisho = try container.mkDecodeIfPresent(ClientListFiltersGaisho.self, forKey: .gaisho)
        self.holiday = try container.mkDecodeIfPresent(ClientListFiltersHoliday.self, forKey: .holiday)
        self.includeAllClients = try container.mkDecodeIfPresent(ClientListFiltersIncludeAllClients.self, forKey: .includeAllClients)
        self.interests = try container.mkDecodeIfPresent(ClientListFiltersInterests.self, forKey: .interests)
        self.lapsed = try container.mkDecodeIfPresent(ClientListFiltersLapsed.self, forKey: .lapsed)
        self.lastContacted = try container.mkDecodeIfPresent(ClientListFiltersLastContacted.self, forKey: .lastContacted)
        self.merchandisePreference = try container.mkDecodeIfPresent(ClientListFiltersMerchandisePreference.self, forKey: .merchandisePreference)
        self.profession = try container.mkDecodeIfPresent(ClientListFiltersProfession.self, forKey: .profession)
        self.purchaseHistoryPatterns = try container.mkDecodeIfPresent(ClientListFiltersPurchaseHistoryPatterns.self, forKey: .purchaseHistoryPatterns)
        self.specialDates = try container.mkDecodeIfPresent(ClientListFiltersSpecialDates.self, forKey: .specialDates)
        self.tRLevel = try container.mkDecodeIfPresent(ClientListFiltersTRLevel.self, forKey: .tRLevel)
        self.thankYou = try container.mkDecodeIfPresent(ClientListFiltersThankYou.self, forKey: .thankYou)
        self.wasCICCompleted = try container.mkDecodeIfPresent(ClientListFiltersWasCICCompleted.self, forKey: .wasCICCompleted)
        self.events = try container.mkDecodeIfPresent(ClientListFiltersEvents.self, forKey: .events)
        self.opportunities = try container.mkDecodeIfPresent(ClientListFiltersOpportunities.self, forKey: .opportunities)
        self.segment10k = try container.mkDecodeIfPresent(ClientListFiltersSegment10k.self, forKey: .segment10k)
        self.spendLevel = try container.mkDecodeIfPresent(ClientListFiltersSpendLevel.self, forKey: .spendLevel)
    }
}
