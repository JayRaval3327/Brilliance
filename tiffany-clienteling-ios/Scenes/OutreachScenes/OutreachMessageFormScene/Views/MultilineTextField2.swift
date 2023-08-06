//
//  BoldMultilineTextField.swift
//  tiffany-clienteling-ios
//
//  Created by Mark Ho on 2023-08-01.
//
import StylableSwiftUI
import MaisonKit
import SwiftUI

struct BoldMultilineTextField: View {
    private let placeholder: String
    private let minimumHeight: Double

    @Binding private var text: String

    init (_ placeholder: String = "", minimumHeight: Double = 0, text: Binding<String>) {
        self.placeholder = placeholder
        self.minimumHeight = minimumHeight
        self._text = text
    }

    var body: some View {
        ZStack(alignment: .topLeading) {
            self.placeholderView
            TextView(text: self.$text)
                .padding(.top, 4)
                .frame(minHeight: self.minimumHeight)
                .clearScrollBackground()
        }
        // Remove default padding to match other views
        .padding(.leading, -4)
        .padding(.top, -12)
    }

    @ViewBuilder
    private var placeholderView: some View {
        if self.text.isEmpty {
            Text(verbatim: self.placeholder)
                // Fix to align the placeholder view
                .padding(.leading, 4)
                .padding(.top, 12)
                .disabled(true)
        }
    }
}

struct TextView: UIViewRepresentable {
 
    @Binding var text: String
    @EnvironmentObject private var styleContainer: UIKitStyleContainer
    func makeUIView(context: Context) -> UITextView {
        let textView = UITextView()
        textView.delegate = context.coordinator
        
        return textView
    }
 
    func updateUIView(_ textView: UITextView, context: Context) {
        let boldText = text.components(separatedBy: " ")
            .map { makeBoldIfNeeded(word: $0) }
            .joined(with: " ")
        textView.attributedText = boldText
    }
    
    private func makeBoldIfNeeded(word: String) -> NSMutableAttributedString {
        let font = self.styleContainer.font(for: "input/title") ?? .systemFont(ofSize: 20)
        let boldFont = UIFont(descriptor: font.fontDescriptor.withSymbolicTraits(.traitBold)!, size: font.pointSize)
        let boldAttributes = [NSAttributedString.Key.font: boldFont]
        let regularAttributes = [NSAttributedString.Key.font: font]
        return NSMutableAttributedString(string: word, attributes: self.isPlaceHolder(word) ? boldAttributes : regularAttributes)
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator($text)
    }
     
    class Coordinator: NSObject, UITextViewDelegate {
        var text: Binding<String>
     
        init(_ text: Binding<String>) {
            self.text = text
        }
     
        func textViewDidChange(_ textView: UITextView) {
            self.text.wrappedValue = textView.text
        }
    }
    
    func isPlaceHolder(_ text: String) -> Bool {
        return text.range(of: "([A-Z]_[A-Z])", options: .regularExpression) != nil
    }
}

extension Sequence where Iterator.Element == NSMutableAttributedString {
    func joined(with separator: NSAttributedString) -> NSMutableAttributedString {
        return self.reduce(NSMutableAttributedString()) { (r, e) in
            if r.length > 0 {
                r.append(separator)
            }
            r.append(e)
            return r
        }
    }

    func joined(with separator: String = "") -> NSMutableAttributedString {
        return self.joined(with: NSAttributedString(string: separator))
    }
}
