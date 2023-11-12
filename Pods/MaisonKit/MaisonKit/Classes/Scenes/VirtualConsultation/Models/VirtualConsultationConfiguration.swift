// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import BambuserLiveShoppingOnetoOne

/// Configuration for  virtual consultation. These values are passed directly into the Bambuser SDK.
public struct VirtualConsultationConfiguration {
    /// The region it can be .global or .eu. You will get the correct value to use from Bambuser.
    public let region: Region
    /// The organisation Identifier. You should get this from Bambuser.
    public let organizationID: String
    /// Use or not of SSO. Enabling this will attempt to log the user in directly with SSO and will required you to provide the ID token from your SSO provider.
    public let enableSSO: Bool

    /// Creates a new `VirtualConsultationConfig`
    /// - Parameters:
    ///   - region: The region it can be .global or .eu
    ///   - organizationID: The organisation Identifier
    ///   - enableSSO: bool value to decide the use of SSO or not
    public init(region: Region, organizationID: String, enableSSO: Bool = true ) {
        self.region = region
        self.organizationID = organizationID
        self.enableSSO = enableSSO
    }
}
