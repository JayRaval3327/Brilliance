// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

public struct CarouselHeading: View {

    private let title: String?
    private let accessory: (any View)?

    // Initialiser left internal on purpose, this is a utility view that
    // does not need to be initialised outside of MaisonKitUI.
    internal init<Accessory: View>(title: String, @ViewBuilder accessory: () -> Accessory) {
        self.title = title
        self.accessory = accessory()
    }

    // Initialiser left internal on purpose, this is a utility view that
    // does not need to be initialised outside of MaisonKitUI.
    internal init(title: String?) {
        self.title = title
        self.accessory = nil
    }

    public var body: some View {
        if let title {
            Group {
                if let accessory {
                    Heading(title: title, accessory: { accessory.eraseToAnyView() })
                } else {
                    Heading(title: title)
                }
            }.padding(.horizontal)
        }
    }
}
