// Copyright © 2023 LVMH. All rights reserved.

import MaisonKitUI
import SwiftUI

public extension GenericForm.Field {

    /// Creates a new form field for a barcode.
    /// Use this initialiser if you want to use one of the supported barcode types in MaisonKit, with the default sizing behaviour.
    /// The default sizing behaviour is:
    ///  - `.qrCode` and `.aztecCode`: aspect ratio 1:1 with full available width
    ///  - `.code128Barcode` and `.pdf417Barcode`: height 100pt and full available width
    /// - Parameters:
    ///   - id: the field ID
    ///   - type: the type of barcode to display
    ///   - title: the field's title, shown above the barcode
    ///   - keyPath: the key path of the text to encode into the barcode
    /// - Returns: A new `GenericForm.Field` that will display the type of barcode specified.
    static func code(id: FieldID,
                     type: Barcode.BarcodeType,
                     title: String?,
                     keyPath: KeyPath<Object, String>) -> GenericForm.Field<Object> {
        return GenericForm.Field(id: id) { subject, _, _ in
            BarcodeField(title: title, code: subject.value[keyPath: keyPath], type: type)
        }
    }

    /// Creates a new form field for a barcode created from a filter you specify.
    /// - Parameters:
    ///   - id: the field ID
    ///   - filter: the closure you will use to create a new `CIFilter` that will be used to create the barcode
    ///   - size: the size MaisonKit should use to display the generated barcode
    ///   - title: the field's title, shown above the barcode
    ///   - keyPath: the key path of the text to encode into the barcode
    /// - Returns: A new `GenericForm.Field` that will display the type of barcode specified.
    static func code(id: FieldID,
                     filter: @escaping (Data) -> CIFilter,
                     size: CGSize,
                     title: String?,
                     keyPath: KeyPath<Object, String>) -> GenericForm.Field<Object> {
        return GenericForm.Field(id: id) { subject, _, _ in
            BarcodeField(title: title, code: subject.value[keyPath: keyPath], filter: filter, size: size)
        }
    }
}

private struct BarcodeField<Content: View>: View {

    private let title: String?
    private let code: Content

    init(title: String?, code: Content) {
        self.title = title
        self.code = code
    }

    var body: some View {
        FormField(title: self.title,
                  content: {
            self.code
        })
    }
}

// MARK: - Custom-sized barcode field
private extension BarcodeField where Content == SizedBarcodeView {
    init(title: String?, code: String, filter: @escaping (Data) -> CIFilter, size: CGSize) {
        self.title = title
        self.code = SizedBarcodeView(code: code, filter: filter, size: size)
    }
}

private struct SizedBarcodeView: View {

    let code: String
    let filter: (Data) -> CIFilter
    let size: CGSize

    var body: some View {
        FormTypeCode(content: {
            Barcode(code: self.code, filter: self.filter)
                .frame(width: self.size.width, height: self.size.height)
        })
    }
}

// MARK: - Default barcode field behaviour
private extension BarcodeField where Content == DefaultBarcodeWrapper {
    init(title: String?, code: String, type: Barcode.BarcodeType) {
        self.title = title
        self.code = DefaultBarcodeWrapper(code: code, type: type)
    }
}

private struct DefaultBarcodeWrapper: View {

    @State private var height: Double = 0
    let code: String
    let type: Barcode.BarcodeType

    var body: some View {
        FormTypeCode(content: {
            Barcode(code: self.code, barcodeType: self.type)
                .frame(minHeight: self.type.defaultHeight ?? self.height)
                .readSize(onChange: { newSize in self.height = newSize.width })
        })
    }
}

private extension Barcode.BarcodeType {
    var defaultHeight: Double? {
        switch self {
        case .qrCode, .aztecCode:
            return nil
        case .code128Barcode, .pdf417Barcode:
            return 100
        }
    }
}
