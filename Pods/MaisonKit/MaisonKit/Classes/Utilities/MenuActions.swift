// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import MaisonKitUI

struct MenuActions<Label: View>: View {

    private let actions: [ContextualAction]
    private let performActionType: (ActionType) -> Void
    private let label: Label
    @Binding private var isMenuOpen: Bool

    init(actions: [ContextualAction],
         performActionType: @escaping (ActionType) -> Void,
         label: Label,
         isMenuOpen: Binding<Bool>) {
        self.actions = actions
        self.performActionType = performActionType
        self.label = label
        self._isMenuOpen = isMenuOpen
    }

    var body: some View {
        PulldownMenu(options: self.actions,
                     titleForOption: { $0.localizedTitle },
                     iconForOption: { $0.imageIdentifier.map { .styledImage(identifier: $0) }},
                     onSelectedOption: { action in
            self.isMenuOpen = false
            self.performActionType(action.type)
        },
                     label: { self.label })
        .onTapGesture {
            self.isMenuOpen = true
        }
    }
}
