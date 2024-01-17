// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// Protocol used to represent an object able to make a call
public protocol PhoneLine {
    /// Instructs the implementer to make a phone call to the given number. Once the call is made, the callback should be executed.
    /// - Parameter potentialNumber: the potential phone number to call
    /// - Parameter callback: a closure to execute after the call has been made
    func call(potentialNumber: String, callback: @escaping (CancellableResult) -> Void)
    /// Instructs the implementer to make a facetime call to the given number. Once the call is made, the callback should be executed.
    /// - Parameter potentialNumber: the potential phone number to call
    /// - Parameter callback: a closure to execute after the call has been made
    func faceTime(potentialNumber: String, callback: @escaping (CancellableResult) -> Void)
    /// Whether or not this device can use the tel scheme
    var isCallAvailable: Bool { get }
    /// Whether or not this device can use the facetime scheme
    var isFaceTimeAvailable: Bool { get }
}
