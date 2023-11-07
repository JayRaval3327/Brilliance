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
    private var isInputtingMultistageCharacter = false
    
    init(text: Binding<String>) {
        self._text = text
    }
    
    func makeUIView(context: Context) -> UITextView {
        let textView = UITextView()
        textView.delegate = context.coordinator
        
        return textView
    }
 
    func updateUIView(_ textView: UITextView, context: Context) {
        if !self.isInputtingMultistageCharacter {
            let selectedRange = textView.selectedRange
            textView.attributedText = makeBoldIfNeeded()
            textView.selectedRange = selectedRange
        }
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject, UITextViewDelegate {
        var parent: TextView

        init(_ parent: TextView) {
            self.parent = parent
        }

        func textViewDidChange(_ textView: UITextView) {
            if textView.markedTextRange != nil {
                self.parent.isInputtingMultistageCharacter = true
            } else {
                self.parent.isInputtingMultistageCharacter = false
                self.parent.text = textView.text
            }
        }
    }
    
    private func makeBoldIfNeeded() -> NSMutableAttributedString {
        let font = self.styleContainer.font(for: "input/title") ?? .systemFont(ofSize: 20)
        let boldFont = UIFont(descriptor: font.fontDescriptor.withSymbolicTraits(.traitBold)!, size: font.pointSize)
        let attributedString = NSMutableAttributedString(string: text)
        let normalAttributes: [NSAttributedString.Key: Any] = [.font: font]
        attributedString.addAttributes(normalAttributes, range: NSRange(location: 0, length: attributedString.length))
        let pattern = #"\b[A-Z]+(_[A-Z]+)+\b"#
        if let regex = try? NSRegularExpression(pattern: pattern, options: []) {
            let matches = regex.matches(in: text, options: [], range: NSRange(location: 0, length: text.utf16.count))
            for match in matches {
                attributedString.addAttribute(.font, value: boldFont, range: match.range)
            }
        }
        return attributedString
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
