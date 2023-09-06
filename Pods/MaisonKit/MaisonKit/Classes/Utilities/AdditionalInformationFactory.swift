// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKitUI
import StylableSwiftUI
import SwiftUI

/// A simple wrapper to allow creation Additional information view with alignement.
public struct AdditionalInformationFactory {
    /// The closure that will create the view that represents this additionalInformation.
    public let makeView: () -> any View

    /// Creates a new `AdditionalInformationFactory`.
    /// - Parameters:
    ///   - makeView: The closure that will create the view that represents the Additional information view
    public init<V: View>(makeView: @escaping () -> V) {
        self.makeView = makeView
    }
    /// Creates a new `AdditionalInformationFactory` with a given array of `TypedField` and `alignment`.
    /// - Parameters:
    ///   - additionalInfos: Array of typedFields that contains the additional informations
    ///   - alignment: Used to determine the alignment of the additional info, `.center` by default.
    public init(additionalInfos: [TypedField], alignment: HorizontalAlignment = .center) {
        self.makeView = {
            let itemsInPairs = Array(additionalInfos.pairs)
            return PairedInformationView(pairs: itemsInPairs, alignment: alignment).pairedInformationViewStyle(.block)
        }
    }
}
