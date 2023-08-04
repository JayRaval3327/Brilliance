//
//  MultilineTextField2.swift
//  tiffany-clienteling-ios
//
//  Created by Mark Ho on 2023-08-01.
//

import SwiftUI

struct MultilineTextField2: View {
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

struct MultilineTextField2_Previews: PreviewProvider {
    static var previews: some View {
        MultilineTextField2(text: .constant("Hello World!"))
    }
}

struct TextView: UIViewRepresentable {
 
    @Binding var text: String
 
    func makeUIView(context: Context) -> UITextView {
        let textView = UITextView()
        textView.delegate = context.coordinator
        
        return textView
    }
 
    func updateUIView(_ uiView: UITextView, context: Context) {
        let attrs = [NSAttributedString.Key.font: UIFont.boldSystemFont(ofSize: uiView.font?.pointSize ?? 11)]
        
        let boldText = text.components(separatedBy: " ")
            .map({ isPlaceHolder($0) ? NSMutableAttributedString(string: $0, attributes: attrs) : NSMutableAttributedString(string: $0) })
            .joined(with: " ")
        
        uiView.attributedText = boldText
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
