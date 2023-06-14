//
//  ResignKeyboardOnTapGesture.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 14/06/2023.
//
import SwiftUI

struct ResignKeyboardOnTapGesture: ViewModifier {

    private var gesture = TapGesture().onEnded { _ in
        UIApplication.shared.endEditing(true)
    }

    func body(content: Content) -> some View {
        content.gesture(gesture)
    }
}

extension View {
    func resignKeyboardOnTapGesture() -> some View {
        return modifier(ResignKeyboardOnTapGesture())
    }
}

extension UIApplication {
    func endEditing(_ force: Bool) {
        // https://stackoverflow.com/a/58031897/1027644
        self.connectedScenes
            .compactMap { ($0 as? UIWindowScene)?.keyWindow }
            .first?
            .endEditing(force)
    }
}
