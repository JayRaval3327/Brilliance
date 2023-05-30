//
//  FiltersView.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 10/05/2023.
//

import SwiftUI
import StylableSwiftUI
import MaisonKitUI

protocol Filterable: Identifiable & Hashable {
    var name: String { get }
}

struct FiltersView<Filter: Filterable>: View {
    
    let filters: [Filter]
    let didTapFilter: (Filter) -> Void
    @Binding var selectedFilters: Set<Filter>
    
    var body: some View {
        self.buildFilters(filters: self.filters)
    }
    
    @ViewBuilder
    private func buildFilters(filters: [Filter]) -> some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 5) {
                ForEach(filters, id: \.self) { filter in
                    FormTypeButton(title: filter.name,
                                   isSelected: self.selectedFilters.contains(filter),
                                   badge: nil,
                                   onTap: { self.didTapFilter(filter) })
                }
            }
            .padding(.horizontal)
            .padding(.vertical, 11)
        }
    }
}
