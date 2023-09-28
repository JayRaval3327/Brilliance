// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import Combine
extension HomeDisplayable {
    static let loadingDisplayable = HomeDisplayable(
        title: "Loading Title",
        widgets: [
            .buildKPIWidget(title: "Loading Title",
                            handler: WidgetDataHandler(buildPublisher: {
                                return Just(.found(KPIWidget.loadingItems)).eraseToAnyPublisher()
                            },
                                                       storeCancellable: { _ in })),
            .appointmentsWidget(actionPerformer: { _ in },
                                handler: WidgetDataHandler(buildPublisher: {
                                    return Just(.found(.loadingDisplayable)).eraseToAnyPublisher()
                                },
                                                           storeCancellable: { _ in })),
            .buildNewsWidget(title: "News Loading Widget",
                             handler: WidgetDataHandler(buildPublisher: {
                                 return Just(.found(NewsWidget.loadingItems)).eraseToAnyPublisher()
                             },
                                                        storeCancellable: { _ in }) )
        ]
    )
}

extension KPIWidget {
    static let loadingItems = [
        KPIWidgetItem(title: "Loading", subtitle: "loading"),
        KPIWidgetItem(title: "Loading", subtitle: "loading"),
        KPIWidgetItem(title: "Loading", subtitle: "loading")
    ]
}

extension NewsWidget {
    static let loadingItems = [
        NewsWidgetItem(id: UUID().uuidString, title: "Loading", image: .styledImage(identifier: "logo"), content: "Loading", url: URL(string: "https://example.com")!),
        NewsWidgetItem(id: UUID().uuidString, title: "Loading", image: .styledImage(identifier: "logo"), content: "Loading", url: URL(string: "https://example.com")!),
        NewsWidgetItem(id: UUID().uuidString, title: "Loading", image: .styledImage(identifier: "logo"), content: "Loading", url: URL(string: "https://example.com")!)
    ]
}
