// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// A form type that usually represents a barcode. May be of different types (QR code, or other)
public struct FormTypeCode<Content: View>: View {

    private let content: Content

    /// Creates a new `FormTypeCode` with the content from the given closure
    /// - Parameter content: A closure that will be executed immediately and will return the view to be displayed inside the form
    public init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    public var body: some View {
        StylableGroup("form-type-code") {
            self.content
        }
    }
}

public extension FormTypeCode where Content == Barcode? {
    /// Creates a new `FormTypeCode` with the given string to encode and the type of barcode that should be displayed
    /// - Parameters:
    ///   - code: The string that should be encoded in the barcode
    ///   - barcodeType: The type of barcode that should be displayed
    init(code: String, barcodeType: Barcode.BarcodeType) {
        self.content = Barcode(code: code, barcodeType: barcodeType)
    }
}

#if DEBUG
struct FormTypeCode_Previews: PreviewProvider {
    static var previews: some View {
        Group {
            VStack {
                FormTypeCode(content: {
                    Barcode(code: "123123123", barcodeType: .code128Barcode)
                        .frame(width: 300, height: 80)
                })
                FormTypeCode(content: {
                    Barcode(code: "123123123", barcodeType: .aztecCode)
                        .frame(width: 300, height: 300)
                })
                FormTypeCode(code: "123123123", barcodeType: .pdf417Barcode)
                    .frame(width: 300, height: 80)
                FormTypeCode(code: "123123123", barcodeType: .qrCode)
                    .frame(width: 300, height: 300)
            }
        }
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif // DEBUG
