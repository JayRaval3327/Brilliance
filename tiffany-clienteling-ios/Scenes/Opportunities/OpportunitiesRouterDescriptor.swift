//
//  OpportunitiesRouterDescriptor.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-16.
//

import Foundation
import MaisonKit

struct OpportunitiesRouterDescriptor: RouteDescriptor {
    public static let identifier: Identifier = "OpportunitiesRouterDescriptor"

    /// A opportunity that will limit the results to be part of
    public let selectedOpportunity: Opportunity?
    
    /// Closure invoked when tapping to cancel
    public let onCancel: ((UIViewController) -> Void)

    /// Creates a new `OpportunitiesRouterDescriptor`
    /// - Parameters:
    ///   - selectedOpportunity: A opportunity that will limit the results to be part of
    public init(selectedOpportunity: Opportunity?,
                onCancel: @escaping ((UIViewController) -> Void)) {
        self.selectedOpportunity = selectedOpportunity
        self.onCancel = onCancel
    }
}
