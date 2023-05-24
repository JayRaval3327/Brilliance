//
//  BackgroundScrollViewModifier.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 24/05/2023.
//

import SwiftUI
import SwiftUI

private struct BackgroundScrollViewModifier: ViewModifier {

    @ViewBuilder
    func body(content: Content) -> some View {
        if #available(iOS 16, *) {
            content.scrollContentBackground(.hidden)
        } else {
            content
        }
    }
}

extension View {
    func clearScrollBackground() -> some View {
        self.modifier(BackgroundScrollViewModifier())
    }
}
