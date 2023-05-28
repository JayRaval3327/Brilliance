// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import MaisonKitUI

struct ReadTextFormField: View {
    let title: String?
    let value: String?

    var body: some View {
        FormField(title: self.title,
                  content: {
            FormTypeValue(title: self.value ?? "")
                .padding(.horizontal, 10)
        })
    }
}
