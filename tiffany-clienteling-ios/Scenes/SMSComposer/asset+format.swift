//
//  asset+format.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-09-06.
//

import Foundation

enum ImageFormat {
    case gif, other
}

extension String {
    func contains(_ string: String) -> Bool {
        return range(of: string, options: [.literal, .caseInsensitive, .diacriticInsensitive]) != nil
    }
    
    // Checks if every element in `strings` is contained.
    func contains(_ strings: [String]) -> Bool {
        guard strings.isEmpty else {
            return false
        }
        var allContained = true
        for string in strings {
            allContained = allContained && contains(string)
        }
        return allContained
    }
}

extension Data {
    func format() -> ImageFormat {
        if let string = String(data: self, encoding: .isoLatin1) {
            let prefix = String(string.prefix(30))
            if
                prefix.contains("GIF87a") ||
                    prefix.contains("GIF89a")
            {
                return .gif
            }
        }
        return .other
    }
}
