// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKitUI
import SwiftUI
import Combine

public extension GenericForm.Field {

    /// Creates an accordion component in a form
    /// - Parameters:
    ///   - id: The ID of this field
    ///   - items: the items to put in the accordion
    /// - Returns: A new `GenericForm.Field` that shows an accordion with the given fields
    static func accordion(id: FieldID,
                          items: [AccordionItem]) -> GenericForm.Field<Object> {
        return GenericForm.Field(id: id, validationClosure: nil) { _, _, _ in
            return AccordionField(items: items)
                .padding(.horizontal)
        }
    }
}

private struct AccordionField: View {
    let items: [AccordionItem]
    @EnvironmentObject var webStylist: WebStylist

    init(items: [AccordionItem]) {
        self.items = items
    }

    var body: some View {
        let builder = HTMLBuilder(cssString: self.webStylist.themedCSSString)
        return Accordion(items: self.items.map {
            switch $0.content {
            case .html(let htmlString):
                return Accordion.Item(id: $0.id,
                                      title: $0.title,
                                      html: builder.build(content: htmlString),
                                      didTapLink: {
                    UIApplication.shared.open($0)
                })
            case .text(let text):
                return Accordion.Item(id: $0.id,
                                      title: $0.title,
                                      body: text)
            }
        }, initiallyExpandedItemIDs: [])
    }
}
