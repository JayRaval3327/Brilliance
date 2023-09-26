// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// An object to hold list of options together with its default selection
public struct FieldOptions<Option> {

    /// The list of options
    public let options: [Option]
    /// The default selection
    public let defaultSelection: Option?

    /// Creates a new instance of `FieldOptions`.
    /// - Parameters:
    ///   - options: The list of options
    ///   - defaultSelection: The default selection
    ///   - setSingleOptionToDefaultSelection: When having only one option the default selection will be this only option.
    public init(options: [Option], defaultSelection: Option? = nil, setSingleOptionToDefaultSelection: Bool = true) {
        self.options = options

        if setSingleOptionToDefaultSelection, options.count == 1 {
            self.defaultSelection = options.first
        } else {
            self.defaultSelection = defaultSelection
        }
    }
}
