// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// A container for the data required by the copy link form
public struct PBLCopyLinkFormDisplayable {
    /// The data displayed on the form attached to this displayable
    public let data: AnyFormData
    /// The form to display on the copy pay by link form
    public let page: GenericForm.Page<AnyFormData>

    /// Creates a new `PBLCopyLinkFormDisplayable`
    /// - Parameters:
    ///   - data: The data displayed on the form attached to this displayable
    ///   - page: The form to display on the copy pay by link form
    public init(data: AnyFormData, page: GenericForm.Page<AnyFormData>) {
        self.data = data
        self.page = page
    }
}
