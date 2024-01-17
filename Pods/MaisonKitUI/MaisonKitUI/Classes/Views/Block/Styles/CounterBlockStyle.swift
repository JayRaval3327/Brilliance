// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI

/// The counter block style. Displays two texts next to each other, and a subtitle beneath them.
public struct CounterBlockStyle: BlockStyle {

    private let phase: String?

    /// Creates a new `CounterBlockStyle`.
    /// - Parameter phase: The counter phase.
    /// This will be used to build the stylable group that wraps this style. Usually, this will be a number between 1-10.
    public init(phase: String?) {
        self.phase = phase
    }

    @ViewBuilder
    public func makeBody(configuration: Configuration) -> some View {
        StylableGroup(self.phase.map { StylistIdentifier($0).within("counter").description } ?? "counter") {
            VStack(alignment: .leading, spacing: 8) {
                HStack(alignment: .firstTextBaseline, spacing: 0) {
                    configuration.title
                    Text.body("/")
                    configuration.body
                }
                configuration.subtitle
            }
            .padding(10)
            .style("background")
        }
    }
}

public extension BlockStyle where Self == CounterBlockStyle {

    /// Convenience function to create a new `BlockStyle` of type `CounterBlockStyle`
    /// - Parameter phase: The counter phase.
    /// This will be used to build the stylable group that wraps this style. This must be a number between 1-10.
    /// - Returns: A new `BlockStyle`
    static func counter(phase: Int) -> Self {
        let phaseText = phase > 0 && phase < 11 ? String(format: "%02d", phase) : nil
        return CounterBlockStyle(phase: phaseText)
    }

    /// Convenience function to create a new `BlockStyle` of type `CounterBlockStyle`
    /// - Parameter phase: The counter phase.
    /// This will be used to build the stylable group that wraps this style.
    /// - Returns: A new `BlockStyle`
    static func counter(phase: String) -> Self {
        return CounterBlockStyle(phase: phase)
    }
}
