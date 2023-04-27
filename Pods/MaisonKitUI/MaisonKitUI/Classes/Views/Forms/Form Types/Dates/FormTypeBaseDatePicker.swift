// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI

public struct FormTypeBaseDatePicker<Object, ExpandedView: View>: View {

    @Environment(\.isEnabled) private var isEnabled

    @Binding private var object: Object?
    @State private var isExpanded: Bool = false
    private let titleForValue: (Object?) -> String
    private let expandedView: ExpandedView

    public init(object: Binding<Object?>,
                isExpanded: Bool = false,
                titleForValue: @escaping (Object?) -> String,
                @ViewBuilder expandedView: () -> ExpandedView) {
        self._object = object
        self._isExpanded = State(initialValue: isExpanded)
        self.titleForValue = titleForValue
        self.expandedView = expandedView()
    }

    public var body: some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(for: "form-type-picklist",
                                                            variant: self.isEnabled ? nil : FormTypeState.disabled.rawValue)) {
            HStack(spacing: 0) {
                Text(self.titleForValue(self.object)).style("title")
                Spacer()
                Group {
                    if self.isExpanded {
                        Button(action: {
                            self.object = nil
                        }, label: {
                            MaisonKitImage(source: .styledImage(identifier: "icon-clear"))
                        })
                    } else {
                        MaisonKitImage(source: .styledImage(identifier: "icon-up"))
                    }
                }.frame(width: 20, height: 20)
            }
            .contentShape(Rectangle())
            .onTapGesture {
                withAnimation(.easeOut) {
                    self.isExpanded.toggle()
                }
            }
        }
        if self.isExpanded {
            StylableGroup(StylistIdentifier.buildFullIdentifier(for: "form-type-picker", variant: nil)) {
                self.expandedView
            }
        }
    }
}
