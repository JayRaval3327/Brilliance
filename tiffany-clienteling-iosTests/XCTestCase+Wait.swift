//
//  XCTestCase+Wait.swift
//  tiffany-clienteling-iosTests
//
//  Created by Yona Harel on 28/11/2023.
//

import XCTest
import CombineExpectations

private let defaultTimeout: TimeInterval = 5

extension XCTestCase {
    func wait<R: PublisherExpectation>(for publisherExpectation: R, description: String = "") throws -> R.Output {
        return try self.wait(for: publisherExpectation, timeout: defaultTimeout, description: description)
    }
}
