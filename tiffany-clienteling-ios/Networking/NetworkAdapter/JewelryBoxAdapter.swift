//
//  ClientPurchasesAdapter.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 09/05/2023.
//

import Foundation
import MaisonKit
import SwiftUI
import Combine

typealias SpendingBreakdownResultPublisher = AnyPublisher<Result<SpendingBreakdownDisplayable, ErrorDisplayable>, Error>

protocol JewelryBoxAdapter {
    func getAllPurchasesForClient(filters: [JewelryBoxDisplayable.Filter], sort: SortItem?, clientID: String) async throws -> JewelryBoxDisplayable
    func getStatsForClient(clientID: String) async throws -> SpendingBreakdownDisplayable
    func getFilterForm() -> AnyPublisher<Result<DynamicFormDisplayable, ErrorDisplayable>, Error>
    func getFilterDates(data: AnyFormData)
}

extension NetworkAdapter: JewelryBoxAdapter {
    
    func getAllPurchasesForClient(filters: [JewelryBoxDisplayable.Filter], sort: SortItem?, clientID: String) async throws -> JewelryBoxDisplayable {
        return try await self.networking.transactionsControllerJewelleryBoxOrderLine(clientId: clientID,
                                                                                     pageIndex: nil,
                                                                                     pageSize: nil,
                                                                                     sort: sort.map { Sort(availableSorts: [],
                                                                                                           selectedSort: SelectedSort(key: $0.id, order: .asc))})
        .tryMap({ responses in
            switch responses {
            case .status200(let response):
                return response
            case .badRequestError(let json),
                    .unauthorizedError(let json),
                    .internalServerError(let json),
                    .notFoundError(let json):
                if let errorMessage = json.getErrorMessage() {
                    throw ErrorDisplayable(localizedDescription: errorMessage)
                }
                throw DefaultAPIError()
            }
        })
        .mapToFutureViewModel { response in
            return JewelryBoxDisplayable(orders: response.orderline.compactMap { item in
                guard let id = item.orderNumber else { return nil }
                return JewelryBoxDisplayable.Order(id: id + "@\(UUID().uuidString)",
                                                   sku: item.sku,
                                                   title: item.productDescription,
                                                   productImage: item.productImageURL.map { URL(string: $0) }?.map { .url($0) },
                                                   date: item.invoiceDate)
            }, sortItems: [SortItem(id: OrderLineSortKeys.orderNumber.rawValue, title: "Order Number")])
        }
        .value
    }
    
    func getStatsForClient(clientID: String) async throws -> SpendingBreakdownDisplayable {
        return try await networking.transactionsControllerJewelleryBoxSpendingBreakdown(clientId: clientID)
            .tryMap { responses in
                switch responses {
                case .status200(let response):
                    return response
                case .badRequestError(let json),
                        .unauthorizedError(let json),
                        .notFoundError(let json):
                    guard let message = json["message"].string,
                            let statusCode = json["statusCode"].string else {
                        throw ErrorDisplayable.connectionError
                    }
                    throw ErrorDisplayable(localizedDescription: message,
                                           localizedTitle: String(format: Labels.errorTitle, statusCode))
                case .internalServerError(let json):
                    let message = json["message"].string ?? String(format: Labels.errorTitle, 500)
                    throw ErrorDisplayable(localizedDescription: message,
                                           localizedTitle: "Internal Server Error")
                }
            }
            .mapToFutureViewModel { SpendingBreakdownDisplayable(from: $0.spendingBreakdown) }
            .value
    }
    
    func getFilterForm() -> AnyPublisher<Result<DynamicFormDisplayable, MaisonKit.ErrorDisplayable>, Error> {
        
        let filterData = AnyFormData(data: [
            FilterFormFieldKeys.startDate: Date(),
            FilterFormFieldKeys.endDate: Date()
        ])
        
        let form = DynamicFormDisplayable(
            page: self.getFilterPage(),
            data: filterData
        )
        return Just(.success(form))
            .delay(for: .milliseconds(10), scheduler: DispatchQueue.main)
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }
    
    private func getFilterPage() -> GenericForm.Page<AnyFormData> {
        GenericForm.Page(
            id: UUID().uuidString,
            sections: [
                GenericForm.Section(title: nil, fields: [
                    .date(id: "startDate",
                          title: "Start Date",
                          placeholder: "Select start date",
                          keyPath: \AnyFormData[dynamicMember: FilterFormFieldKeys.startDate]),
                    
                    .date(id: "endDate",
                          title: "End Date",
                          placeholder: "Select end date",
                          keyPath: \AnyFormData[dynamicMember: FilterFormFieldKeys.endDate])
                ])
            ])
    }
    
    func getFilterDates(data: AnyFormData) {

        print(data.data[FilterFormFieldKeys.startDate])
        print(data.data[FilterFormFieldKeys.startDate])
        
        guard let startDate: Date = data.getData(forKey: FilterFormFieldKeys.startDate),
              let endDate: Date = data.getData(forKey: FilterFormFieldKeys.endDate) else {
            print("NO startDate")
            return
        }
        print(endDate)
        print(startDate)
    }
    
    private enum FilterFormFieldKeys {
        static let startDate = "startDate"
        static let endDate = "endDate"
    }
    
    private enum Labels {
        static let errorTitle = "Failed with status code %@"
    }
}

extension SpendingBreakdownDisplayable {
    init(from response: [JewelleryBoxSpendingBreakdown.JewelleryBoxSpendingBreakdownSpendingBreakdown]?) {
        let cards: [CardDisplayable] = response?.map { item in
            switch item {
            case .breakdownListStat(let stat):
                return .list(ListCard(from: stat))
            case .breakdownMultiValueCircular(let stat):
                return .graph(GraphCard(from: stat))
            }
        } ?? []
        self.init(cards: cards)
    }
}

extension SpendingBreakdownDisplayable.ListCard {
    init(from stat: BreakdownListStat) {
        self.init(id: stat.title,
                  title: MKLocalizedString(stat.title, comment: ""),
                  subtitle: nil,
                  items: stat.items.map { item in
            SelectionListItem(id: item.title, title: item.title, content: URL(string: item.icon).map { .image(.url($0)) })
        })
    }
}
extension SpendingBreakdownDisplayable.GraphCard {
    init(from stat: BreakdownMultiValueCircular) {
        let title = stat.title.isEmpty ? Localization.Strings.notAvailable : MKLocalizedString(stat.title, comment: "title of the stat")
        self.init(id: UUID().uuidString,
                  title: title,
                  subtitle: nil,
                  items: stat.items.map {
            let title = $0.title.isEmpty ? Localization.Strings.notAvailable : MKLocalizedString($0.title,
                                                                                                 comment: "title of the stat")
            return SpendingBreakdownDisplayable.GraphItem(title: title,
                                                          subtitle: MKLocalizedStringOptional($0.subtitle, comment: ""),
                                                          color: Color(hex: $0.color),
                                                          value: $0.value)
        })
    }
}
