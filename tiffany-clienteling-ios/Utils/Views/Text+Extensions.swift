//
//  Text+Extensions.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 18/12/2023.
//

import SwiftUI
import StylableSwiftUI

extension Text {
    static func title(verbatim text: String) -> some View {
        return Text(verbatim: text)
            .style("title")
    }
    
    static func subtitle(verbatim text: String) -> some View {
        return Text(verbatim: text)
            .style("subtitle")
    }

    static func body(verbatim text: String) -> some View {
        return Text(verbatim: text)
            .style("body")
    }
}
