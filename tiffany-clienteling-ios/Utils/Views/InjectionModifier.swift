//
//  InjectionModifier.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 28/06/2023.
//

import SwiftUI
import Biodag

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
}
