// MH Private Clienteling
// 11/09/2022

import Foundation

protocol Weakifiable {}
extension NSObject: Weakifiable {}
extension Weakifiable where Self: AnyObject {
    /// Removes the need to put [weak self] in a closure adds a weakifying layer to avoid boilerplate code
    /// - Parameter closure: closure that provides unwrapped self to perform any functionality safely
    /// - Returns: callback with the payload
    func weakify<Value>(
        code: @escaping (_ strongSelf: Self, Value) -> Void
    ) -> (Value) -> Void {
        return { [weak self] data in
            guard let self else { return }
            code(self, data)
        }
    }
}

extension Weakifiable {
    func setter<Object: AnyObject, Value>(
        for object: Object,
        keyPath: ReferenceWritableKeyPath<Object, Value>
    ) -> (Value) -> Void {
        return { [weak object] value in
            object?[keyPath: keyPath] = value
        }
    }
    
    func weakify<Object: AnyObject, Value>(
        _ object: Object,
        code: @escaping (_ strongObject: Object, Value) -> Void
    ) -> (Value) -> Void {
        return { [weak object] data in
            guard let object else { return }
            code(object, data)
        }
    }
}
