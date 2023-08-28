// Copyright © 2023 LVMH. All rights reserved.

import Foundation

extension String {

    /// Return initials of the specified maximum number of words in a `String`.
    /// - Parameters:
    ///   - maxNumberOfWords: The method will return the initials of the first `maxNumberOfWords` words in the given string. `3` by default.
    ///   - uppercased: Specifies if the return value must be uppercased. `True` by default.
    ///   - separator: Specifies the separator used to divide the given string into words. By default the space character is used.
    /// - Returns: A `String` composed of the initials of the first `maxNumberOfWords` words.
    func initials(_ maxNumberOfWords: Int = 3, uppercased: Bool = true, separator: String = " ") -> String {
        let initialsString = self.components(separatedBy: separator)
                                 .prefix(maxNumberOfWords)
                                 .map { $0.prefix(1) }
                                 .joined()
        return uppercased ? initialsString.uppercased() : initialsString
    }
}
