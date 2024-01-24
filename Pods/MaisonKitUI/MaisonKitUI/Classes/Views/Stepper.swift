// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// A stepper view used to
public struct Stepper: View {

    private enum Constants {
        static let buttonSize = CGSize(width: 34, height: 28)
    }

    @Binding private var value: Int
    private let range: ClosedRange<Int>

    private var isAtLowerBoundOrBelow: Bool {
        self.value <= self.range.lowerBound
    }

    private var isAtUpperBoundOrAbove: Bool {
        self.value >= self.range.upperBound
    }

    /// Creates a new `Stepper` with the current value and a range that the value should be constrained to
    /// Tapping on the left button decreases the value by 1 and tapping on the right button increases it by one.
    /// - Parameters:
    ///   - value: The binding to the value that is modified by this stepper.
    ///   - range: The range the value should be constrained to.
    public init(value: Binding<Int>, range: ClosedRange<Int>) {
        self._value = value
        self.range = range
    }

    public var body: some View {
        StylableGroup("stepper") {
            HStack(spacing: 8) {
                self.buildButton(iconName: "icon-minus",
                                 identifier: "button-icon-left",
                                 shouldDisable: self.isAtLowerBoundOrBelow,
                                 action: { self.value -= 1 })
                self.line
                self.buildButton(iconName: "icon-add",
                                 identifier: "button-icon-right",
                                 shouldDisable: self.isAtUpperBoundOrAbove,
                                 action: { self.value += 1 })
            }
            .fixedSize()
            .padding(.horizontal, 8)
            .style("background")
        }
    }

    @ViewBuilder
    private func buildButton(iconName: StylistIdentifier, identifier: String, shouldDisable: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action,
               label: {
            StylableGroup(StylistIdentifier.buildFullIdentifier(for: identifier,
                                                                variant: shouldDisable ? "disabled" : nil)) {
                MaisonKitImage(source: .styledImage(identifier: iconName))
                    .frame(width: 20, height: 20)

            }.frame(width: Constants.buttonSize.width, height: Constants.buttonSize.height)
        })
        .disabled(shouldDisable)
    }

    @ViewBuilder
    private var line: some View {
        Rectangle().frame(minWidth: 1,
                          idealWidth: 1,
                          maxWidth: 1,
                          maxHeight: .infinity)
        .accentColor(.clear)
        .foregroundColor(.clear)
        .style("line")
        .padding(.vertical, 4)
    }
}

#if DEBUG
struct Stepper_Previews: PreviewProvider {
    static var previews: some View {
        VStack {
            Stepper(value: .constant(5), range: 0...10)
            Stepper(value: .constant(0), range: 0...10)
            Stepper(value: .constant(10), range: 0...10)
        }
        .fixedSize()
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
