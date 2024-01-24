// Copyright © 2020 LVMH. All rights reserved.

import SwiftUI
import Combine
import MaisonKitUI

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
    @State private var contentHeight: CGFloat = 0

    init(viewModel: OutreachMessageViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        self.buildForm()
            .padToAvoidKeyboardIfNeeded()
            .withNoticeText(text: self.viewModel.noticeText)
    }

    @ViewBuilder
    private func buildForm() -> some View {
        VStack(spacing: 16) {
            FormGroup {
                if self.viewModel.shouldShowSubject {
                    self.buildSubjectField()
                }
                if self.viewModel.messageFieldType == .editableText {
                    self.buildMessageField()
                }
            }
            .padding(.top)
            .padding(.horizontal)
            if self.viewModel.messageFieldType == .html {
                self.buildHtmlPreviewField()
            }
        }
    }

    @ViewBuilder
    private func buildHtmlPreviewField() -> some View {
        ScrollView {
            // We don't want to have a navigation for this web view so we block the link tapping by having an empty closure for `didTapLink`
            WebView(htmlSource: .string(self.viewModel.message), didTapLink: { _ in }, contentHeight: self.$contentHeight)
                .frame(height: self.contentHeight)
        }
    }

    @ViewBuilder
    private func buildSubjectField() -> some View {
        FormField(title: Labels.outreachMessageInputSubjectTitle,
                  showRequiredIndicator: self.viewModel.isSubjectRequired,
                  showDivider: self.viewModel.messageFieldType == .editableText) {
            Group {
                if self.viewModel.isSubjectEditable {
                    FormTypeText(value: self.$viewModel.subject,
                                 placeholder: Labels.outreachMessageInputSubjectPlaceholder,
                                 icon: nil)

                } else {
                    FormTypeValue(title: self.viewModel.subject)
                }
            }
            .padding(.horizontal, 8)
        }
    }

    @ViewBuilder
    private func buildMessageField() -> some View {
        FormField(title: Labels.outreachMessageInputMessageTitle,
                  showRequiredIndicator: self.viewModel.isMessageRequired,
                  showDivider: false) {
            FormTypeText(value: self.$viewModel.message,
                         multiline: true,
                         placeholder: Labels.outreachMessageInputMessagePlaceholder,
                         icon: nil)
            .padding(.horizontal, 8)
            .frame(minHeight: 22)
        }
    }
}
