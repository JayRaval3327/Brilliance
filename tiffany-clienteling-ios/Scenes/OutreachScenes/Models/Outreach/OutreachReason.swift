//
//  OutreachReason.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-07-21.
//

import Foundation

public struct OutreachReason: Identifiable, Hashable, Equatable {

    /// The language code is the identifier
    public var id: String {
        return self.code
    }

    /// The reason code,
    public let code: String
    /// The reason name
    public let name: String

    public init(code: String, name: String) {
        self.code = code
        self.name = name
    }
}


extension OutreachReason {
    static var availableReasons: [Self] {
        let reasons = [OutreachReason(code: "001", name: "Reason 1"),
                       OutreachReason(code: "002", name: "Reason 2"),
                       OutreachReason(code: "003", name: "Reason 3"),
                       OutreachReason(code: "004", name: "Reason 4")]
        return reasons
    }
    
    static var selectedReason: Self {
        return availableReasons[0]
    }
}
