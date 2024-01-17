// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI
import MaisonKitUI

struct OrderFieldsView: View {

    private let sectionFields: [OrderSectionField]
    private let removeLastDivider: Bool

    init(sectionFields: [OrderSectionField], removeLastDivider: Bool = false) {
        self.sectionFields = sectionFields
        self.removeLastDivider = removeLastDivider
    }

    var body: some View {
        VStack(spacing: 0) {
            ForEach(0..<self.sectionFields.count, id: \.self) { index in
                OrderFieldView(field: self.sectionFields[index],
                               isLast: self.removeLastDivider && index == self.sectionFields.count - 1)
            }
        }
    }
}
