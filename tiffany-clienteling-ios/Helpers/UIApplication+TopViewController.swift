//
//  TopViewController.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 04/07/2023.
//

import Foundation
import UIKit

extension UIApplication {
    public func topViewController(controller: UIViewController? = nil,
                                  windowScene: UIWindowScene? = UIApplication.shared.connectedScenes.first as? UIWindowScene) -> UIViewController? {
        if controller == nil {
            return topViewController(controller: windowScene?.keyWindow?.rootViewController, windowScene: windowScene)
        }
        
        if let navigationController = controller as? UINavigationController {
            return topViewController(controller: navigationController.visibleViewController, windowScene: windowScene)
        }
        
        if let tabController = controller as? UITabBarController {
            if let selectedViewController = tabController.selectedViewController {
                return topViewController(controller: selectedViewController, windowScene: windowScene)
            }
        }
        
        if let presentedViewController = controller?.presentedViewController {
            return topViewController(controller: presentedViewController, windowScene: windowScene)
        }
        
        return controller
    }
}
