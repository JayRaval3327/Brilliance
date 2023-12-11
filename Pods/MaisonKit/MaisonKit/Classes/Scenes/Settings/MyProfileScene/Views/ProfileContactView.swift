// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import MaisonKitUI

struct ProfileContactView: View {

    let textDetails: String
    let email: String
    let onTap: () -> Void

    var body: some View {
        VStack(alignment: .center, spacing: 10) {
            Text.body(self.textDetails)
                .lineLimit(nil)
                .fixedSize(horizontal: false, vertical: true)
            self.buildEmailLink()
        }.frame(maxWidth: .infinity)
    }

    private func buildEmailLink() -> some View {
        Button(action: {
            self.onTap()
        }, label: {
            Text.body(self.email)
        })
        .buttonStyle(PlainButtonStyle())
    }
}
