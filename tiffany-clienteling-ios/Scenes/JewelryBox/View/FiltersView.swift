//
//  FiltersView.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 10/05/2023.
//

import SwiftUI
import StylableSwiftUI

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
        StylableGroup("filters") {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 5) {
                    ForEach(filters, id: \.self) { filter in
                        Button {
                           didTapFilter(filter)
                        } label: {
                           buildFilter(filter: filter)
                        }
                    }
                }
                .padding(.horizontal)
                .padding(.vertical, 11)
            }
            .style("background")
        }
    }
    
    
    private func buildFilter(filter: Filter) -> some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(for: "button-filters",
                                                            variant: self.selectedFilters.contains(filter) ? "selected" : nil)) {
            HStack(spacing: 2) {
                Text(filter.name)
                    .style("title")
            }
            .padding(EdgeInsets(top: 8, leading: 14, bottom: 8, trailing: 14))
            .style("background")
        }
    }
}
