// Copyright © 2021 LVMH. All rights reserved.

import Foundation

/// A closure that takes a UIViewController and returns nothing
@available(*, unavailable, message: "Deprecated on version 0.28.0. Use `ActionTypeHandler.onDone` instead.")
public typealias OnDoneClosure = ((UIViewController) -> Void)?

/// A closure to pass for performimg `ActionType`
public typealias ActionTypeClosure = (ActionType) -> Void

public struct ActionTypeHandler {
    /// A closure that takes a UIViewController as a parameter and returns nothing.
    /// You can use this closure to handle the 'done' event for example when a view controller is dismissed or completed its task.
    public let onDone: ((UIViewController) -> Void)?
    /// A closure that takes an ActionType as a parameter and returns nothing.
    /// This closure allows you to handle specific `ActionType`, enabling you to perform custom actions based on the type.
    public let handleActionType: ((ActionType) -> Void)?

    /// Create new `ActionTypeHandler`
    /// - Parameters:
    ///   - onDone: `Optional`. A closure that takes a `UIViewController` and returns nothing
    ///   - handleActionType: `Optional`. A closure that takes a `ActionType` and returns nothing
    public init(onDone: ((UIViewController) -> Void)? = nil,
                handleActionType: ((ActionType) -> Void)? = nil) {
        self.onDone = onDone
        self.handleActionType = handleActionType
    }
}

/// A representation of the available actions to be performed by a `ContextualAction`.
public enum ActionType {
    /// An action that will provide a `RouteDescriptor`.
    /// - Parameters:
    ///   - routeDescriptorFactory: A closure that takes an `ActionTypeHandler` as a parameter and returns a `RouteDescriptor`.
    ///     You can use the `ActionTypeHandler` to create custom closures for handling actions related to view controllers.
    ///   - preferredPresentationStyle: A preferred presentation style for the this action.
    ///     Note: Setting the preferred presentation style is not a guarantee that the action will be presented in that manner
    case routeDescriptorProvider(routeDescriptorFactory: (ActionTypeHandler) -> RouteDescriptor,
                                 preferredPresentationStyle: PresentationStyle = .push)

    /// An action that will provide a type-erased `Scene`.
    /// - Parameters:
    ///   - sceneFactory: Takes a closure to be invoked when the scene has finished doing its job.
    ///   - preferredPresentationStyle: A preferred presentation style for the this action.
    ///     Note: Setting the preferred presentation style is not a guarantee that the action will be presented in that manner
    case sceneProvider(sceneFactory: (ActionTypeHandler) -> AnyScene,
                       preferredPresentationStyle: PresentationStyle = .push)

    /// An action that will perform an arbitrary closure.
    case actionExecutor(action: () -> Void)
}
