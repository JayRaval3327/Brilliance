// Copyright © 2020 LVMH. All rights reserved.

import SwiftUI
import Combine
import StylableSwiftUI
import MaisonKit

struct OutreachMessageFormView: View {

    private enum Labels {
        static let outreachMessageInputSubjectTitle = MKLocalizedString("outreach.message.input.subject.title",
                                                                        comment: "Title for subject input field in outreach")
        static let outreachMessageInputSubjectPlaceholder = MKLocalizedString("outreach.message.input.subject.placeholder",
                                                                              comment: "Placeholder for subject line when editing a message in outreach")
        static let outreachMessageInputMessageTitle = MKLocalizedString("outreach.message.input.message.title",
                                                                        comment: "Title for message input field in outreach")
        static let outreachMessageInputMessagePlaceholder = MKLocalizedString("outreach.message.input.message.placeholder",
                                                                              comment: "Placeholder for message line when editing a message in outreach")
    }

    @ObservedObject var viewModel: OutreachMessageViewModel

    init(viewModel: OutreachMessageViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        self.buildForm()
            .padToAvoidKeyboardIfNeeded()
    }

    @ViewBuilder
    private func buildForm() -> some View {
        VStack(alignment: .leading, spacing: 0) {
            if self.viewModel.messageFieldType == .html {
                self.buildHtmlPreviewFields()
                    .withNoticeText(text: self.viewModel.noticeText)
            } else {
                self.buildTextFields()
            }
            Spacer()
        }
        .style("background")
    }

    @ViewBuilder private func buildTextFields() -> some View {
        Spacer().frame(height: 20)
        if self.viewModel.shouldShowSubject {
            self.buildSubjectField()
        }
        self.buildMessageField()
    }

    @ViewBuilder
    private func buildHtmlPreviewFields() -> some View {
        if self.viewModel.shouldShowSubject {
            self.buildSubjectField()
        }
        WebView(htmlSource: .string(self.viewModel.message))
            .padding(.top)
    }

    @ViewBuilder
    private func buildSubjectField() -> some View {
        FormFieldView(subtitle: Labels.outreachMessageInputSubjectTitle, isRequired: self.viewModel.isSubjectRequired) {
            if self.viewModel.isSubjectEditable {
                TextField(self.$viewModel.subject)
                    .placeHolder(Text(Labels.outreachMessageInputSubjectPlaceholder),
                                                               shouldShow: self.viewModel.subject.isEmpty)
                    .frame(height: 22)
            } else {
                Text(verbatim: self.viewModel.subject)
            }
        }
        .styleAsInputRow(isBlurred: self.viewModel.subject.isEmpty, includeDivider: true)
    }

    @ViewBuilder
    private func buildMessageField() -> some View {
        FormFieldView(subtitle: Labels.outreachMessageInputMessageTitle, isRequired: self.viewModel.isMessageRequired) {
            MultilineTextField(Labels.outreachMessageInputMessagePlaceholder,
                               text: self.$viewModel.message)
                .frame(minHeight: 22)
        }
        .styleAsInputRow(isBlurred: self.viewModel.message.isEmpty)
    }
}


extension TextField where Label == Text {
    init(_ text: Binding<String>) {
        self.init("", text: text)
    }

    init(_ text: Binding<String>, onEditingChanged: @escaping (Bool) -> Void, onCommit: @escaping () -> Void) {
        self.init("",
                  text: text,
                  onEditingChanged: onEditingChanged,
                  onCommit: onCommit)
    }
}

private struct NoticeMessageView: View {

    let text: String

    var body: some View {
        return Text(verbatim: self.text)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 5)
            .style("title")
    }
}

extension View {
    func withNoticeText(text: String?, variant: String? = nil) -> some View {
        VStack(spacing: 0) {
            if let text = text {
                StylableGroup(StylistIdentifier.buildFullIdentifier(for: "banners", variant: variant)) {
                    NoticeMessageView(text: text)
                        .style("background")
                }
                .transition(.move(edge: .top))
                .animation(.easeOut, value: text)
            }
            self
        }
    }
}

/// A view modifier that takes into account the keyboard's height and then adapts the content
/// inside it to ignore the safe area in the bottom if the keyboard is not presented or pad
/// the content from the bottom by the same amount as the height of the keyboard
struct AdaptsToSoftwareKeyboard: ViewModifier {

    @State private var currentHeight: CGFloat = 0

    func body(content: Content) -> some View {
        GeometryReader { proxy in
            content
                .padding(.bottom, self.currentHeight - proxy.safeAreaInsets.bottom)
                .onReceive(Publishers.keyboardHeight) { self.currentHeight = $0 }
                .animation(.default, value: self.currentHeight)
        }.edgesIgnoringSafeArea(.bottom)
    }
}

extension View {
    @ViewBuilder
    func padToAvoidKeyboardIfNeeded() -> some View {
        self.modifier(AdaptsToSoftwareKeyboard())
    }
}

extension View {
    @ViewBuilder
    func styleRow(stylistIdentifier: String, variant: String? = nil, includeDivider: Bool = false) -> some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(for: stylistIdentifier, variant: variant)) {
            self
                .addStyledRowDivider(if: includeDivider, position: .bottom)
                .padding(.horizontal)
                .style("background")
        }
    }

    @ViewBuilder
    func styleAsListRow(variant: String? = nil, includeDivider: Bool = false) -> some View {
        self.styleRow(stylistIdentifier: "list-row", variant: variant, includeDivider: includeDivider)
    }

    @ViewBuilder
    func styleAsInputRow(variant: String? = nil, includeDivider: Bool = false) -> some View {
        self.styleRow(stylistIdentifier: "input", variant: variant, includeDivider: includeDivider)
    }

    @ViewBuilder
    func styleAsInputRow(isBlurred: Bool, includeDivider: Bool = false) -> some View {
        self.styleAsInputRow(variant: isBlurred ? "blurred" : nil, includeDivider: includeDivider)
    }
}

/// A multi-line text editor.
struct MultilineTextField: View {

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
            TextEditor(text: self.$text)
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
// Copyright © 2021 LVMH. All rights reserved.

import SwiftUI
import Combine
import StylableSwiftUI

struct KeyboardAdaptive: ViewModifier {
    @State private var keyboardHeight: CGFloat = 0

    func body(content: Content) -> some View {
        content
            .offset(y: -keyboardHeight)
            .onReceive(Publishers.keyboardHeight) { self.keyboardHeight = $0 }
            .animation(.easeOut, value: self.keyboardHeight)
    }
}

extension View {
    func keyboardAdaptive() -> some View {
        ModifiedContent(content: self, modifier: KeyboardAdaptive())
    }
}

extension Publishers {
    static var keyboardHeight: AnyPublisher<CGFloat, Never> {
        let willShow = NotificationCenter.default.publisher(for: UIResponder.keyboardWillShowNotification)
            .map { $0.keyboardHeight }

        let willHide = NotificationCenter.default.publisher(for: UIResponder.keyboardWillHideNotification)
            .map { _ in CGFloat(0) }

        return MergeMany(willShow, willHide)
            .eraseToAnyPublisher()
    }
}

extension Foundation.Notification {
    var keyboardHeight: CGFloat {
        return (userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect)?.height ?? 0
    }
}
// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import SwiftUI

private struct BackgroundScrollViewModifier: ViewModifier {

    @ViewBuilder
    func body(content: Content) -> some View {
        if #available(iOS 16, *) {
            content.scrollContentBackground(.hidden)
        } else {
            content
        }
    }
}

extension View {
    func clearScrollBackground() -> some View {
        self.modifier(BackgroundScrollViewModifier())
    }
}
