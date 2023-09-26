//
//  DisabledNotificationAdapter.swift
//  tiffany-clienteling-ios
//
//  Created by Bernard on 31.8.23.
//

import Foundation
import MaisonKit
import Combine

struct DisabledNotificationAdapter: NotificationsAdapter {
    
    func requestRegisterForNotifications(onDone: @escaping (Result<Void, Error>) -> Void) {
        
    }
    
    func hasNotificationsPermissions(completion: @escaping (Bool) -> Void) {
        completion(true)
    }
}
