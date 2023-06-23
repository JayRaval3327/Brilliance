// Copyright © 2020 LVMH. All rights reserved.

import Foundation
import MaisonKit
import Combine
import MaisonKitUI
import SwiftUI

extension NetworkAdapter: DashboardAdapter {
    func getDashboardItems(userId: String, filters: MaisonKit.SelectedFilters?) -> AnyPublisher<Result<DashboardDisplayable, ErrorDisplayable>, Error> {
        return self.networking.dashboardsControllerFindAll(userId: userId, filters: filters)
            .unwrapDefaultSuccessResponse()
            .mapToResultViewModel { dashboard in
                return DashboardDisplayable(dashboard.data.result)
            }
    }
}

extension DashboardDisplayable {
    init(_ dashboard: Dashboards) {
        let items: [any StatItemDisplayView] = dashboard.items.map {
            switch $0 {
            case .dashboardMultiValueBar(let data):
                return MultiValueBarStat(data: .init(data))
            case .dashboardSingleValueBar(let data):
                return SingleValueBarStat(data: .init(data))
            case .dashboardSimpleStat(let data):
                return SimpleStat(data: .init(data))
            case .dashboardCircularStat(let data):
                return CircularProgressStat(data: .init(data))
            case .dashboardMultiValueCircular(let data):
                return MultiCircularStat(data: .init(data))
            }
        }
        let filters: [FilterData] = dashboard.filters.availableFilters.map {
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
        }
        let selectedFilters: MaisonKit.SelectedFilters = dashboard.filters.selectedFilters.reduce(into: [:]) {
            $0[$1.key] = $1.items.map(\.value)
        }
        self.init(title: MKLocalizedString(dashboard.title, comment: "Dashboard title"),
                  items: items,
                  filters: filters,
                  selectedFilters: selectedFilters)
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
    init(_ data: DashboardMultiValueBar) {

        let sections = data.bars.map {
            MultiValueBarStatBlockView.CategoriesSection(
                title: MKLocalizedString($0.title, comment: "MultiValueBarStatBlockView CategoriesSection title"),
                numberOfColumns: 2,
                items: $0.progressBarValues.map {
                    MultiValueBarStatBlockView.Value(
                        value: $0.value,
                        color: Color(hex: $0.color),
                        title: MKLocalizedString($0.name, comment: "MultiValueBarStatBlockView Value title"),
                        subtitle: MKLocalizedString($0.displayValue, comment: "MultiValueBarStatBlockView Value subtitle")
                    )
                }
            )
        }

        self.init(
            title: MKLocalizedString(data.title, comment: "MultiValueBarStatBlockView title"),
            value: MaisonKit.TypedValue(from: data.value,
                                        dateFormatter: .short,
                                        currencyFormatter: .short).toString(),
            categoriesSections: sections
        )
    }
}

extension SingleValueBarStatBlockView.Data {
    init(_ data: DashboardSingleValueBar) {
        self.init(
            title: MKLocalizedString(data.title, comment: "SingleValueBarStatBlockView title"),
            value: MaisonKit.TypedValue(from: data.value,
                                        dateFormatter: .short,
                                        currencyFormatter: .short).toString(),
            subtitle: MKLocalizedString(data.subtitle ?? "", comment: "SingleValueBarStatBlockView subtitle"),
            progress: CGFloat(data.progressBarValue.value)
        )
    }
}

extension SimpleStatBlockView.Data {
    init(_ data: DashboardSimpleStat) {
        self.init(
            title: MKLocalizedString(data.title, comment: "SimpleStatBlockView title"),
            value: MaisonKit.TypedValue(from: data.value,
                                        dateFormatter: .short,
                                        currencyFormatter: .short).toString(),
            subtitle: MKLocalizedString(data.subtitle ?? "", comment: "SimpleStatBlockView subtitle")
        )
    }
}

extension CircularProgressStatBlockView.Data {
    init(_ data: DashboardCircularStat) {
        self.init(
            title: MKLocalizedString(data.title, comment: "CircularProgressStatBlockView title"),
            value: MaisonKit.TypedValue(from: data.value,
                                        dateFormatter: .short,
                                        currencyFormatter: .short).toString(),
            subtitle: MKLocalizedString(data.subtitle, comment: "CircularProgressStatBlockView subtitle"),
            categories: data.circularBarValues.map {
                CircularProgressStatBlockView.Value(
                    value: $0.value,
                    color: Color(hex: $0.color),
                    title: MKLocalizedString($0.name, comment: "CircularProgressStatBlockView title"),
                    subtitle: $0.displayValue
                )
            }
        )
    }
}

extension MultiCircularStatBlockView.Data {
    init(_ data: DashboardMultiValueCircular) {
        self.init(
            title: MKLocalizedString(data.title, comment: "MultiCircularStatBlockView title"),
            items: data.items.map {
                MultiCircularStatBlockView.Value(
                    value: CGFloat($0.value),
                    color: Color(hex: $0.color.replacingOccurrences(of: "#", with: "")),
                    title: MKLocalizedString(data.title, comment: "MultiCircularStatBlockView title"),
                    body: $0.subtitle ?? "\(Int($0.value * 100))%"
                )
            }
        )
    }
}
