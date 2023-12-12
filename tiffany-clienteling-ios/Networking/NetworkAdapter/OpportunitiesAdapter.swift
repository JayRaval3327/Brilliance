//
//  OpportunitiesAdapter.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 01/06/2023.
//

import Foundation
import MaisonKit
import Combine
import MaisonKitUI

typealias OpportunitiesResultPublisher = AnyPublisher<Result<[OpportunityDisplayable], ErrorDisplayable>, Error>

protocol OpportunitiesAdapter {
    func getOpportunities(selectedFilters: AnyFormData?, selectedSort: SelectedSortValue?) -> AnyPublisher<Result<OpportunitiesDisplayable, ErrorDisplayable>, Error>
    func fetchClientOpportunities(for clientID: String?) -> OpportunitiesResultPublisher
    func getOpportunityDetailsForm(opportunityID: String) -> AnyPublisher<Result<AnyFormWizardDisplayable, ErrorDisplayable>, Error>
    func getOpportunityEditForm(withOpportunityID opportunityId: String?) -> AnyPublisher<Result<AnyFormWizardDisplayable, ErrorDisplayable>, Error>
    func upsertOpportunity(for clientID: String?, withOpportunityID opportunityId: String?, data: AnyFormData) -> Future<String, ErrorDisplayable>
    func searchProduct(sku: String, opportunityID: String) -> AnyPublisher<Result<ProductOpportunityDisplayable, ErrorDisplayable>, Error>
    func upsertProductsToOpportunity(for opportunityID: String, withProducts products: [ProductAddDisplayable]) -> Future<String, MaisonKit.ErrorDisplayable>
    func fetchOpportunityProducts(for opportunityID: String) -> AnyPublisher<Result<[ProductOpportunityDisplayable], ErrorDisplayable>, Error>
    func deleteOpportunity(for opportunityID: String, withClientID clientID: String?) -> Future<Void, ErrorDisplayable>
    func updateOpportunities(for clientID: String?)
    func searchOpportunities(searchText: String) -> OpportunitiesResultPublisher
}

extension NetworkAdapter: OpportunitiesAdapter {
    private enum Constant {
        static let selectedClientKey = "selectedClient"
    }
    
    private enum Labels {
        static let clientNameFieldTitle = MKLocalizedString("opportunity.form-field.client-name.title", comment: "Title for the client name field in the form")
    }
    
    func getOpportunities(selectedFilters: MaisonKit.AnyFormData?, selectedSort: MaisonKit.SelectedSortValue?) -> AnyPublisher<Result<OpportunitiesDisplayable, MaisonKit.ErrorDisplayable>, Error> {
        self.updateclientOpportunities(for: nil, selectedFilters: selectedFilters)
            .mapToResultViewModel { result in
                switch result {
                case .success(let opportunity):
                    let filterData = OpportunitiesFilterData()
                    let data = selectedFilters ?? AnyFormData(data: [:])
                    
                    if let sections = opportunity.filters {
                        let filterPage = GenericForm.Page(id: UUID().uuidString, sections: sections.map(GenericForm.Section.init))
                        return OpportunitiesDisplayable(opportunities: opportunity.opportunities.map(OpportunityDisplayable.init),
                                                        selectedSortValue: selectedSort,
                                                        filterForm: DynamicFormDisplayable(page: filterPage, data: data))
                    }
                    
                    return OpportunitiesDisplayable(opportunities: opportunity.opportunities.map(OpportunityDisplayable.init),
                                                    selectedSortValue: selectedSort,
                                                    filterForm: DynamicFormDisplayable(page: filterData.getFilterPageAnyFormData(), data: data))
                case .failure(let failure):
                    throw failure
                }
            }
            .eraseToAnyPublisher()
    }
    
    func searchOpportunities(searchText: String) -> OpportunitiesResultPublisher {
        return self.networking.opportunityControllerFindOpportunities(text: searchText, sort: nil, filters: nil)
            .unwrapDefaultSuccessResponse()
            .mapToResultViewModel { response in
                return response.data.result.opportunities.map { OpportunityDisplayable(from: $0) }
            }
    }
    
    func updateOpportunities(for clientID: String?) {
        if let clientID {
            self.updateClientTimeline(for: clientID)
        }
        self.updateclientOpportunities(for: nil)
    }
    
    func fetchClientOpportunities(for clientID: String?) -> AnyPublisher<Result<[OpportunityDisplayable], ErrorDisplayable>, Error> {
        return self.updateclientOpportunities(for: clientID)
            .mapToResultViewModel { result in
                switch result {
                case .success(let opportunity):
                    return opportunity.opportunities.map(OpportunityDisplayable.init)
                case .failure(let failure):
                    throw failure
                }
            }
    }

    func getOpportunityDetailsForm(opportunityID: String) -> AnyPublisher<Result<AnyFormWizardDisplayable, ErrorDisplayable>, Error> {
        self.buildSchemaPublisher(for: opportunityID)
            .mapToResultViewModel { schema in
                let pages: [GenericForm.Page<AnyFormData>] = {
                    guard let page = schema.pages.first else { return [] }
                    var genericPage = GenericForm.Page(page: page)
                    if let clientID = self.extractClientID(from: page) {
                        genericPage.replaceField(withID: FieldID.accountNameId,
                                                 with: self.getClient360Field(clientID: clientID))
                    }
                    return [genericPage]
                }()
                return AnyFormWizardDisplayable(
                    structure: GenericForm.Structure(pages: pages,
                                                     rules: .create(schema: schema)),
                    data: AnyFormData(data: schema.formFieldsAsDynamicData)
                )
            }
    }
    
    func getOpportunityEditForm(withOpportunityID opportunityId: String?) -> AnyPublisher<Result<AnyFormWizardDisplayable, ErrorDisplayable>, Error> {
        self.buildSchemaPublisher(for: opportunityId)
            .mapToResultViewModel { [weak self] schema in
                guard let self else { throw ErrorDisplayable.emptyResult }
                let pages: [GenericForm.Page<AnyFormData>] = {
                    guard let page = schema.pages.first else {
                        return []
                    }
                    var genericPage = GenericForm.Page(page: page)
                    if opportunityId == nil {
                        /// means we are creating a new opportunity and we need to select a client
                        /// if it is an existing opportunity we can't change the client.
                        genericPage.insertField(withField: self.getClientSelectionField(), at: 0)
                    }
                    return [genericPage]
                }()
                return AnyFormWizardDisplayable(
                    structure: GenericForm.Structure(pages: pages,
                                                     rules: .create(schema: schema)),
                    data: AnyFormData(data: schema.formFieldsAsDynamicData)
                )
            }
    }
    
    func deleteOpportunity(for opportunityID: String, withClientID clientID: String?) -> Future<Void, MaisonKit.ErrorDisplayable> {
        let publisher = self.networking.opportunitiesControllerDeleteOpportunity(opportunityId: opportunityID)
        return publisher
            .unwrapDefaultSuccessResponse()
            .mapToFutureViewModel { [weak self] _ in
                self?.updateclientOpportunities(for: clientID)
            }
    }
    
    func fetchOpportunityProducts(for opportunityID: String) -> AnyPublisher<Result<[ProductOpportunityDisplayable], ErrorDisplayable>, Error> {
        return updateOpportunityProducts(for: opportunityID)
            .mapToResultViewModel { result in
                switch result {
                case .success(let opportunity):
                    return opportunity.products?.map(ProductOpportunityDisplayable.init) ?? []
                case .failure(let failure):
                    throw failure
                }
            }
    }
    
    func upsertOpportunity(for clientID: String?, withOpportunityID opportunityId: String?, data: AnyFormData) -> Future<String, ErrorDisplayable> {
        if let opportunityId {
            return self.networking.opportunitiesControllerUpdateClient(opportunityId: opportunityId,
                                                                       validationOnly: nil,
                                                                       pageId: nil,
                                                                       acceptLanguage: self.currentAcceptLanguageHeaderValue,
                                                                       patchOrPostClient: ResourceFieldChange.createChanges(from: data.data))
            .mapToFutureViewModel { [weak self] _ in
                self?.updateOpportunities(for: clientID)
                return opportunityId
            }
        }
        let client = data.clientName as MaisonKit.SelectedClient?
        guard let upsertedClientID = clientID ?? client?.id else {
            return Future { $0(.failure(.dataError)) }
        }
        return self.networking.clientControllerCreateOpportunity(clientId: upsertedClientID,
                                                                 validationOnly: nil,
                                                                 pageId: nil,
                                                                 acceptLanguage: self.currentAcceptLanguageHeaderValue,
                                                                 patchOrPostClient: ResourceFieldChange.createChanges(from: data.data))
        .unwrapDefaultSuccessResponse()
        .handleEvents(receiveOutput: { [weak self] _ in
            self?.updateOpportunities(for: upsertedClientID)
        })
        .mapToFutureViewModel { $0 }
    }
    
    func searchProduct(sku: String, opportunityID: String) -> AnyPublisher<Result<ProductOpportunityDisplayable, MaisonKit.ErrorDisplayable>, Error> {
        self.networking.productsControllerScanProductBySKU(sku: sku, opportunityId: opportunityID)
            .unwrapDefaultSuccessResponse()
            .mapToResultViewModel { response in
                return ProductOpportunityDisplayable(from: response.data.result)
            }
    }
    
    func upsertProductsToOpportunity(for opportunityID: String, withProducts products: [ProductAddDisplayable]) -> Future<String, ErrorDisplayable> {
        return self.networking.opportunitiesControllerUpdateProducts(opportunityId: opportunityID,
                                                                     acceptLanguage: self.currentAcceptLanguageHeaderValue,
                                                                     body: products.map { UpdateProduct(id: nil, quantity: $0.quantity, sku: $0.sku) })
        .unwrapDefaultSuccessResponse()
        .mapToFutureViewModel {[weak self] response in
            self?.updateOpportunityProducts(for: opportunityID)
            return response.id
        }
    }
    
    private func buildSchemaPublisher(for opportunityId: String?) -> AnyPublisher<FormSchema, Error> {
        if let opportunityId {
            return self.networking.opportunitiesControllerGetFormSchemaByResourceId(opportunityId: opportunityId,
                                                                                    acceptLanguage: self.currentAcceptLanguageHeaderValue)
            .unwrapDefaultSuccessResponse()
            .eraseToAnyPublisher()
        }
        return self.networking.opportunitiesControllerGetFormSchema(cRMFieldName: nil,
                                                                    searchValue: nil,
                                                                    acceptLanguage: self.currentAcceptLanguageHeaderValue)
        .unwrapDefaultSuccessResponse()
        .eraseToAnyPublisher()
    }

    @discardableResult
    private func updateclientOpportunities(for clientID: String?, 
                                           selectedFilters: MaisonKit.AnyFormData? = nil,
                                           selectedSort: MaisonKit.SelectedSortValue? = nil) -> AnyPublisher<Result<ClientOpportunities, ErrorDisplayable>, Never> {
        
        let jsonFilters: JSON? = {
            guard let selectedFilters else { return nil }
            let changes = ResourceFieldChange.createChanges(from: selectedFilters.data, removeIfEmpty: true)
            let dictionary = changes.reduce(into: [String: Any]()) { dict, fieldChange in
                guard let fieldValue = fieldChange.value else { return }
                switch fieldValue {
                case .bool(let wrapped):
                    dict[fieldChange.fieldId] = wrapped
                case .double(let wrapped):
                    dict[fieldChange.fieldId] = wrapped
                case .string(let wrapped):
                    dict[fieldChange.fieldId] = wrapped
                case .stringArray(let wrapped):
                    dict[fieldChange.fieldId] = wrapped
                }
            }
            return JSON(dictionary)
        }()
        
        let publisher = self.networking
            .opportunityControllerFindOpportunities(text: nil, sort: nil, filters: jsonFilters)
            .unwrapDefaultSuccessResponse()
            .map { $0.data.result }
        return self.clientOpportunitiesStore.update(objectID: "", from: publisher)
    }
    
    @discardableResult
    private func updateOpportunityProducts(for opportunityID: String) -> AnyPublisher<Result<OpportunityProducts, ErrorDisplayable>, Never> {
        let publisher = self.networking
            .opportunitiesControllerGetProducts(opportunityId: opportunityID,
                                                acceptLanguage: self.currentAcceptLanguageHeaderValue)
            .unwrapDefaultSuccessResponse()
            .map { $0 }
        
        return self.clientOpportunityProductsStore.update(objectID: opportunityID, from: publisher)
    }
    
    private enum FieldID {
        static let accountId = "accountId"
        static let accountNameId = "accountNameId"
    }
    
    private func getClient360Field(clientID: String) -> GenericForm.Field<AnyFormData> {
        let action = ActionType.routeDescriptorProvider(routeDescriptorFactory: { _ in
            Client360RouteDescriptor(clientID: clientID)
        }, preferredPresentationStyle: .push)
        
        return .actionText(id: "client",
                           title: Labels.clientNameFieldTitle,
                           actionType: action,
                           keyPath: \AnyFormData.accountNameId)
    }
    
    private func getClientSelectionField() -> GenericForm.Field<AnyFormData> {
        return .selectClient(
            id: Constant.selectedClientKey,
            title: Labels.clientNameFieldTitle,
            placeholder: Labels.clientNameFieldTitle,
            validator: .required,
            keyPath: \AnyFormData.clientName
        )
    }
    
    private func extractClientID(from page: FormSchemaPage) -> String? {
        if let section = page.sections.first,
           let index = section.fields.firstIndex(where: { $0.fieldId == FieldID.accountId }),
           case let .formFieldTextValue(formFieldTextValue) = section.fields[index].value {
            return formFieldTextValue.value
        }
        return nil
    }
}

extension Publisher where Output == ClientControllerCreateOpportunityResponses {
    func unwrapDefaultSuccessResponse() -> Publishers.TryMap<Self, String> {
        self.tryMap { response in
            switch response {
            case .status201(let value):
                return value.id
            default:
                throw DefaultAPIError()
            }
        }
    }
}

extension CurrencyConvertable {
    init(from price: Price) {
        self.init(fractionalUnitAmount: price.value, numberOfFractionalUnitsInMonetaryUnit: price.divisor, currencyCode: price.currency)
    }
}

extension GenericForm.Section {
    mutating func insertField(withField newField: GenericForm.Field<Object>, at index: Int) {
        self.fields.insert(newField, at: index)
    }
}

extension GenericForm.Page {
    mutating func insertField(withField newField: GenericForm.Field<Object>, at index: Int, at sectionIndex: Int = 0) {
        var sectionToReplace = self.sections[sectionIndex]
        sectionToReplace.insertField(withField: newField, at: index)
        self.sections[sectionIndex] = sectionToReplace
    }
}

protocol ProductConvertable {
    var category: String? { get }
    var department: Double? { get }
    var productDescription: String { get }
    var imageURL: String? { get }
    var price: Price { get }
    var sku: String { get }
    var productQuantity: Int { get }
}

extension Product: ProductConvertable {
    var productDescription: String { self.description  }
    var productQuantity: Int { self.quantity ?? 1 }
}

extension OpportunityProduct: ProductConvertable {
    var productDescription: String { self.description ?? "" }
    var price: Price { self.unitPrice }
    var productQuantity: Int { self.quantity }
}

extension ProductOpportunityDisplayable {
    init(from product: ProductConvertable) {
        self.init(
            category: product.category,
            department: product.department,
            description: product.productDescription,
            imageURL: product.imageURL,
            quantity: product.productQuantity,
            sku: product.sku,
            priceWithCurrency: CurrencyConvertable(from: product.price)
        )
    }
}

extension OpportunityDisplayable {
    init(from opportunity: ClientOpportunity) {
        var menuActions: [MenuAction] = []
        if let client = opportunity.client {
            menuActions.append(.outreachMenuAction(clientId: client.id))
            menuActions.append(.client360Action(clientID: client.id))
        }
        
        self.init(id: opportunity.id,
                  tag: MKLocalizedStringOptional(opportunity.stageName, comment: ""),
                  amount: opportunity.amount.toString(),
                  name: opportunity.name,
                  client: opportunity.client,
                  type: MKLocalizedStringOptional(opportunity.type, comment: ""),
                  quickActions: menuActions)
    }
}

extension MenuAction {
    static func client360Action(clientID: String) -> MenuAction {
        let title = MKLocalizedString("opportunity.menu.client360.title",
                                      comment: "The title of the opportunities button in the client 360 menu")
        return MenuAction(localizedTitle: title,
                          imageIdentifier: "icon-eye-open",
                          preferredPresentationStyle: .push) { _ in
            Client360RouteDescriptor(clientID: clientID)
        }
    }
}

extension Optional where Wrapped == Price {
    func toString(with formatter: NumberFormatter? = nil) -> String {
        return self.map { CurrencyConvertable(from: $0).toString(with: formatter) } ?? Localization.Strings.notAvailable
    }
}

extension GenericForm.Field.Rule where Object == AnyFormData {
    static let alwaysDisable: Self = .disable(if: { _, _ in true })
}

extension MenuAction {
    static func notesAndPreferencesAction_(clientId: String) -> MenuAction {
        let title = MKLocalizedString("client360.actions.notes-and-preferences.title",
                                      comment: "The title of the notes and preferences button in the client 360 menu")
        
        return MenuAction(localizedTitle: title,
                          imageIdentifier: "pulldown_icon-notes") { _ in
            NotesAndPreferencesScene(clientId: clientId)
        }
    }
}
