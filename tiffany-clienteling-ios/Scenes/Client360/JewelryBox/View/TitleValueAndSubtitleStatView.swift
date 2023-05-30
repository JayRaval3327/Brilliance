//
//  TitleValueAndSubtitleStatView.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 10/05/2023.
//

import SwiftUI
import StylableSwiftUI
struct BodyStatView: View {

    var text: String

    var body: some View {
        Text(verbatim: self.text)
            .style("body")
            .minimumScaleFactor(0.8)
    }
}
struct TitleStatView: View {

    var text: String

    var body: some View {
        Text(verbatim: self.text)
            .style("title")
            .fixedSize(horizontal: false, vertical: true)
            .lineLimit(2)
            .frame(minHeight: 29, alignment: .top)
    }
}

struct SubtitleStatView: View {
    var text: String

    var body: some View {
        Text(verbatim: self.text)
            .style("subtitle")
            .minimumScaleFactor(0.8)
    }
}


