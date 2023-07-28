//
//  ReasonsDisplayable.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-07-21.
//

import Foundation

public struct ReasonsDisplayable: Codable {
    
    let reasons: [OutreachReasons]

    init(reasons: [OutreachReasons] = []) {
        self.reasons = reasons
    }
}
