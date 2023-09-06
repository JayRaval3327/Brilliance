// Copyright © 2020 LVMH. All rights reserved.

import Foundation
import MaisonKit
import Combine
import SwiftUI

protocol DashboardRefreshing {
    func updateDashboard() async throws
    func startRefreshing() async throws
    func getDashboardStatus() async throws -> Bool
}

extension NetworkAdapter: DashboardAdapter, DashboardRefreshing {
    func getDashboardItems(filters: MaisonKit.SelectedFilters?) -> AnyPublisher<Result<DashboardDisplayable, ErrorDisplayable>, Error> {
        return self.updateDashboards(filters: filters)
            .mapToResultViewModel { result in
                switch result {
                case .success(let dashboard):
                    return DashboardDisplayable(dashboard)
                case .failure(let failure):
                    throw failure
                }
            }
    }

    func updateDashboard() async throws {
        return try await withCheckedThrowingContinuation { continuation in
            self.updateDashboards {
                continuation.resume(returning: ())
            }
        }
    }
    
    func getDashboardStatus() async throws -> Bool {
        let refreshStatus = try await self.networking.dashboardsControllerDashboardsStatus(filters: nil)
            .unwrapDefaultSuccessResponse()
            .asyncValue
        return refreshStatus.refreshed
    }
    
    func startRefreshing() async throws {
        return try await self.networking.dashboardsControllerRefreshDashboards(filters: nil)
            .unwrapDefaultSuccessResponse()
            .asyncValue
    }
    
    @discardableResult
    func updateDashboards(filters: MaisonKit.SelectedFilters? = nil,
                          didFinish: (() -> Void)? = nil) -> AnyPublisher<Result<DashboardsV2, ErrorDisplayable>, Never> {
        let publisher = self.networking
            .dashboardsControllerGetDashboards(filters: filters.map { JSON($0) })
            .unwrapDefaultSuccessResponse()
            .handleEvents(receiveCompletion: { _ in
                didFinish?()
            })

        return self.dashboardStore.update(objectID: "", from: publisher)
    }
}

extension DashboardDisplayable {
    init(_ dashboard: DashboardsV2) {
        let sections = dashboard.dashboards.map { DashboardDisplayable.Section($0) }

        let filters: [FilterData] = dashboard.filters?.availableFilters.map {
            switch $0 {
            case .dashboardFilterImage(let imageFilter):
                return FilterData(title: MKLocalizedString(imageFilter.translationKey, comment: "The translation for the filter's title"),
                                  icon: iconsByFieldApiName[imageFilter.apiName],
                                  pluralTitleFormat: MKLocalizedString(imageFilter.pluralTranslationKey ?? "Several filters",
                                                                       comment: "The title for filters"),
                                  viewBuilder: .imageFilter(.init(id: imageFilter.key,
                                                                  filterItems: imageFilter.items.map(ImageFilterItem.init),
                                                                  displayType: .rows, // TODO: get display type from backend
                                                                  selectionMode: imageFilter.isMultiSelect ? .multiple : .single,
                                                                  required: imageFilter.isRequired)))
            case .dashboardFilterText(let textFilter):
                return FilterData(title: MKLocalizedString(textFilter.translationKey, comment: "The translation for the filter's title"),
                                  icon: iconsByFieldApiName[textFilter.apiName],
                                  pluralTitleFormat: MKLocalizedString(textFilter.pluralTranslationKey ?? "Several filters",
                                                                       comment: "The title for filters"),
                                  viewBuilder: .textFilter(.init(id: textFilter.key,
                                                                 filterItems: textFilter.items.map(TextFilterView.Item.init),
                                                                 selectionMode: textFilter.isMultiSelect ? .multiple : .single,
                                                                 required: textFilter.isRequired)))
            }
        } ?? []

        let selectedFilters: MaisonKit.SelectedFilters = dashboard.filters?.selectedFilters.reduce(into: [:]) {
            $0[$1.key] = $1.items.map(\.value)
        } ?? [:]

        self.init(sections: sections,
                  filters: filters,
                  selectedFilters: selectedFilters)
    }
}

extension DashboardDisplayable.Section {
    init(_ dashboard: Dashboard) {
        let items: [any StatItemDisplayView] = dashboard.components.map {
            switch $0 {
            case .dashboardMultiValueBarV2(let data):
                return MultiValueBarStat(data: .init(data))
            case .dashboardSingleValueBarV2(let data):
                return SingleValueBarStat(data: .init(data))
            case .dashboardSimpleStatV2(let data):
                return SimpleStat(data: .init(data))
            case .dashboardCircularStatV2(let data):
                return CircularProgressStat(data: .init(data))
            case .dashboardMultiValueCircularV2(let data):
                return MultiCircularStat(data: .init(data))
            }
        }

        self.init(title: dashboard.title.map { $0.toLocalizedString() },
                  items: items)
    }
}

extension DashboardTranslation {
    func toLocalizedString() -> String {
        let values: [CVarArg] = self.data?.compactMap {
            switch $0 {
            // TODO: Add an integer type to TypedValue so we don't have to check if the rounded value is the same as the value
            case .typedValueNumber(let number):
                guard let value = number.value else { return nil }
                return NumberFormatter.default.string(from: value as NSNumber)
            default:
                return MaisonKit.TypedValue(from: $0).toString()
            }
        } ?? []

        return String(format: MKLocalizedString(self.key, comment: "Localized string from dashboard"), arguments: values)
    }
}

extension ImageFilterItem {
    init(item: DashboardFilterItemImage) {
        self.init(id: item.value, title: item.displayName, content: .image(.url(item.imageURL)))
    }
}

extension TextFilterView.Item {
    init(item: DashboardFilterItemDefault) {
        self.init(displayName: item.displayName, value: item.value)
    }
}

extension MultiValueBarStatBlockView.Data {
    init(_ data: DashboardMultiValueBarV2) {

        let sections = data.bars.map {
            MultiValueBarStatBlockView.CategoriesSection(
                title: $0.title.toLocalizedString(),
                numberOfColumns: 2,
                items: $0.progressBarValues.enumerated().map { index, item in
                    MultiValueBarStatBlockView.Value(
                        value: item.value,
                        color: Color(hex: colors[safe: index] ?? item.color),
                        title: item.name.toLocalizedString(),
                        subtitle: item.displayValue.toLocalizedString()
                    )
                }
            )
        }

        self.init(
            title: data.title.toLocalizedString(),
            value: data.value.toLocalizedString(),
            categoriesSections: sections
        )
    }
}

extension SingleValueBarStatBlockView.Data {
    init(_ data: DashboardSingleValueBarV2) {
        self.init(
            title: data.title.toLocalizedString(),
            value: MaisonKit.TypedValue(from: data.value,
                                        dateFormatter: .short,
                                        currencyFormatter: .short).toString(),
            subtitle: data.subtitle?.toLocalizedString(),
            progress: CGFloat(data.progressBarValue.value)
        )
    }
}

extension SimpleStatBlockView.Data {
    init(_ data: DashboardSimpleStatV2) {
        self.init(
            title: data.title.toLocalizedString(),
            value: MaisonKit.TypedValue(from: data.value,
                                        dateFormatter: .short,
                                        currencyFormatter: .short).toString(),
            subtitle: data.subtitle?.toLocalizedString()
        )
    }
}

extension CircularProgressStatBlockView.Data {
    init(_ data: DashboardCircularStatV2) {
        self.init(
            title: data.title.toLocalizedString(),
            value: MaisonKit.TypedValue(from: data.value,
                                        dateFormatter: .short,
                                        currencyFormatter: .short).toString(),
            subtitle: data.subtitle.toLocalizedString(),
            categories: data.circularBarValues.enumerated().map { index, item in
                CircularProgressStatBlockView.Value(
                    value: item.value,
                    color: Color(hex: colors[safe: index] ?? item.color),
                    title: item.name,
                    subtitle: item.displayValue.toLocalizedString()
                )
            }
        )
    }
}

extension MultiCircularStatBlockView.Data {
    init(_ data: DashboardMultiValueCircularV2) {
        self.init(
            title: data.title.toLocalizedString(),
            items: data.items.enumerated().map { index, item in
                return MultiCircularStatBlockView.Value(
                    value: CGFloat(item.value/100),
                    color: Color(hex: colors[safe: index] ?? item.color),
                    title: item.title.toLocalizedString(),
                    // The last condition should never happen since $0.value is a double
                    body: item.subtitle?.toLocalizedString() ?? NumberFormatter.default.string(from: item.value as NSNumber) ?? ""
                )
            }
        )
    }
}

let colors = [
    "009CAD",
    "FFBBD9",
    "F49726",
    "10A15E",
    "E01C20",
    "EBC17D",
    "7954A7",
    "3FCBD8",
    "426235",
    "009CAD"
]
