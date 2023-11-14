// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// A typealias for "SpinnerView" to follow the convention of naming views the same as the documentation
public typealias Spinner = SpinnerView

/// A view showing rotating spinner 20x20
public struct SpinnerView: View {

    private enum Constants {
        static let rotationFull: Double = 360
        static let rotationNone: Double = 0
    }

    @State private var rotationAngle: Double = Constants.rotationNone

    private var animation: Animation? {
        return Animation.linear(duration: 1).repeatForever(autoreverses: false)
    }

    /// Creates a new `SpinnerView` instance
    public init() { }

    public var body: some View {
        MaisonKitImage(source: .styledImage(identifier: "icon-spinner"))
            .frame(width: 20, height: 20)
            .rotationEffect(Angle.degrees(self.rotationAngle))
            .animation(self.animation, value: self.rotationAngle)
            .onAppear { self.rotationAngle = Constants.rotationFull }
            .onDisappear { self.rotationAngle = Constants.rotationNone }
    }
}
