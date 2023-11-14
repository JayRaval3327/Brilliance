//
//  InjectionModifier.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 28/06/2023.
//

import SwiftUI
import Biodag
import MaisonKit
import Combine

struct InjectableViewModifier: ViewModifier {
    
    init(resolver: DependencyResolver) {
        resolver.build()
    }
    
    func body(content: Content) -> some View {
        content
    }
}

extension View {
    /// injects modules to a preview
    /// - Parameter modules: the module builder to use
    /// - Returns: view
    func inject(@DependencyResolver.ModuleBuilder _ modules: () -> [Module]) -> some View {
        self.modifier(InjectableViewModifier(resolver: DependencyResolver(modules)))
    }
    func injectForPreview<T>(adapter: Any, type: T.Type) -> some View {
        self.modifier(InjectableViewModifier(resolver: DependencyResolver({
            Module(scope: .singleton) { adapter as! T }
            Module(scope: .singleton) { MockLocalizationAdapter() as LocalizationAdapter }
        })))
    }
}

struct MockLocalizationAdapter: LocalizationAdapter {
    func fetchLocalization() -> AnyPublisher<[LocalizationFiles], ErrorDisplayable> {
        return Fail(error: .emptyResult).eraseToAnyPublisher()
    }
}
