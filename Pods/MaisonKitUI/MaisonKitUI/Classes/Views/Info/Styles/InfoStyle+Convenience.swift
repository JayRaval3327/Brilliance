// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

extension InfoStyle {

    @ViewBuilder
    func createBody(configuration: InfoStyleConfiguration) -> some View {
        switch configuration.mode {
        case .icon:
            self.content(view: configuration.icon, valueView: configuration.value, alignment: configuration.alignment)
        case .label:
            self.content(view: configuration.label, valueView: configuration.value, alignment: configuration.alignment)
        case .none:
            self.content(view: nil, valueView: configuration.value, alignment: configuration.alignment)
        }
    }

    @ViewBuilder
    func content(view: (any View)?, valueView: (any View), alignment: HorizontalAlignment?) -> some View {
        if let alignment {
            switch alignment {
            case .leading:
                Spacer()
                view?.eraseToAnyView()
                valueView.eraseToAnyView()
            case .center:
                view?.eraseToAnyView()
                Spacer()
                valueView.eraseToAnyView()
            case .trailing:
                view?.eraseToAnyView()
                valueView.eraseToAnyView()
                Spacer()
            default:
                view?.eraseToAnyView()
                valueView.eraseToAnyView()
            }
        } else {
            view?.eraseToAnyView()
            valueView.eraseToAnyView()
        }
    }
}
