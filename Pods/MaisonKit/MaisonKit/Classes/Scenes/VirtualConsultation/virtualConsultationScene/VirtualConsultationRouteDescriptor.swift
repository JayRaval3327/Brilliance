//  Copyright © 2023 LVMH. All rights reserved.

public struct VirtualConsultationRouteDescriptor: RouteDescriptor {
    public static let identifier: Identifier = "VirtualConsultationRouteDescriptor"
    // A closure to invoke when the leave button is pressed.
    public let onLeave: (UIViewController) -> Void
    // A closure to invoke when the virtual consultation is finished.
    public let onFinish: (UIViewController) -> Void

    /// Creates a new `VirtualConsultationRouteDescriptor`
    /// - Parameters:
    ///   - onLeave: A closure to invoke when the leave button is pressed.
    ///   - onFinish: A closure to invoke when the virtual consultation is finished.
    public init(onLeave: @escaping (UIViewController) -> Void,
                onFinish: @escaping (UIViewController) -> Void) {
        self.onLeave = onLeave
        self.onFinish = onFinish
    }
}
