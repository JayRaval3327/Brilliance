// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import Foundation
import CoreImage.CIFilterBuiltins

/// A barcode view to display different types of barcodes
public struct Barcode: View {

    @Environment(\.displayScale) private var scale

    /// A set of barcode types whose displays are supported and maintained by MaisonKit
    public enum BarcodeType {
        /// A QR code type (https://en.wikipedia.org/wiki/QR_code)
        case qrCode
        /// A code 128 type (https://en.wikipedia.org/wiki/Code_128)
        case code128Barcode
        /// A PDF 417 code type (https://en.wikipedia.org/wiki/PDF417)
        case pdf417Barcode
        /// An aztec code type (https://en.wikipedia.org/wiki/Aztec_Code)
        case aztecCode
    }

    private let filter: (Data) -> CIFilter
    private let data: Data

    /// Creates a new `Barcode` view
    /// - Parameters:
    ///   - code: the code to encode in the barcode
    ///   - filter: a closure that, given the data to encode into a barcode will return a `CIFilter` to use to create a barcode
    public init?(code: String, filter: @escaping (Data) -> CIFilter) {
        guard let data = code.data(using: .utf8) else { return nil }
        self.data = data
        self.filter = filter
    }

    /// Creates a new `Barcode` view
    /// - Parameters:
    ///   - code: the code to encode in the barcode
    ///   - barcodeType: the type of barcode to encode
    public init?(code: String, barcodeType: BarcodeType) {
        guard let data = code.data(using: .utf8) else { return nil }
        self.data = data
        self.filter = { data in
            switch barcodeType {
            case .qrCode:
                let aFilter = CIFilter.qrCodeGenerator()
                aFilter.message = data
                return aFilter
            case .code128Barcode:
                let aFilter = CIFilter.code128BarcodeGenerator()
                aFilter.message = data
                return aFilter
            case .pdf417Barcode:
                let aFilter = CIFilter.pdf417BarcodeGenerator()
                aFilter.message = data
                return aFilter
            case .aztecCode:
                let aFilter = CIFilter.aztecCodeGenerator()
                aFilter.message = data
                return aFilter
            }
        }
    }

    public var body: some View {
        let context = CIContext()
        let filter = self.filter(self.data)
        if let ciImage = filter.outputImage,
           let cgImage = context.createCGImage(ciImage, from: ciImage.extent) {
            Image(uiImage: UIImage(cgImage: cgImage, scale: self.scale, orientation: .up))
                .interpolation(.none)
                .antialiased(false)
                .resizable()
        }
    }
}
