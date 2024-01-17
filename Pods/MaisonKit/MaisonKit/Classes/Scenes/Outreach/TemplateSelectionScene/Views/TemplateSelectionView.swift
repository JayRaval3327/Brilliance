// Copyright © 2020 LVMH. All rights reserved.

import SwiftUI
import MaisonKitUI

/// A view that allows a user to select a template from a list of templates and filter that list from a list of languages.
struct TemplateSelectionView: View {

    private enum Labels {
        static let templateHeadingTitle = MKLocalizedString("outreach.template-selection.templates.heading.title",
                                                            comment: "The heading to show above the template selection UI in singular")
        static let languagesFormTitle = MKLocalizedString("outreach.template-selection.languages.form.title",
                                                          comment: "The title for the form field in language selection")
    }

    /// This view's view model
    @StateObject private var viewModel: TemplateSelectionViewModel

    /// Iinitializes a new `TemplateSelectionView` with the given view model and navigation bar button closure.
    /// - Parameter viewModel: The view model used to retrieve the data for this view and handle user interactions.
    init(viewModel: TemplateSelectionViewModel) {
        self._viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        ResultStateViewBuilder(result: self.viewModel.templateData)
            .setLoadingView {
                self.buildMain(data: TemplateSelectionData.loadingData)
            }.buildContent(self.buildMain)
    }

    private func buildMain(data: TemplateSelectionData) -> some View {
        MKList {
            VStack(spacing: 16) {
                self.buildLanguageSelectionInput(data: data)
                self.buildSelectionList(data: data)
            }
            .padding()
        }
    }

    private func buildLanguageSelectionInput(data: TemplateSelectionData) -> some View {
        FormGroup {
            FormField(title: Labels.languagesFormTitle,
                      showDivider: false) {
                FormTypePicklist(title: data.selectedLanguage.name,
                                 trailingIcon: .styledImage(identifier: "icon-right"))
                .onPicklistTapped(self.viewModel.didTapLanguages)
                .padding(.horizontal, 8)
            }
        }
    }

    private func buildSelectionList(data: TemplateSelectionData) -> some View {
        FormGroup(title: String(format: Labels.templateHeadingTitle, data.availableTemplates.count)) {
            FormField(showDivider: false) {
                ForEach(data.availableTemplates) { template in
                    FormTypeSelect(title: template.name,
                                   isSelected: self.viewModel.selectedTemplateId == template.id,
                                   subtitle: template.preview,
                                   showDivider: template != data.availableTemplates.last,
                                   onTap: {
                        self.viewModel.selectedTemplateId = template.id
                    })
                    .formTypeSelectStyle(.stacked)
                }
                .padding(.horizontal, 10)
            }
        }
    }
}

private extension TemplateSelectionData {
    static var loadingData: TemplateSelectionData {
        return TemplateSelectionData(availableTemplates: [
            Template(id: UUID().uuidString,
                     name: "Example 1",
                     languageCode: "en",
                     content: "Some content here can be quite long",
                     contentType: .text),
            Template(id: UUID().uuidString,
                     name: "Example 1",
                     languageCode: "en",
                     content: "Some content here can be quite long",
                     contentType: .text),
            Template(id: UUID().uuidString,
                     name: "Example 1",
                     languageCode: "en",
                     content: "Some content here can be quite long",
                     contentType: .text),
            Template(id: UUID().uuidString,
                     name: "Example 1",
                     languageCode: "en",
                     content: "Some content here can be quite long",
                     contentType: .text),
            Template(id: UUID().uuidString,
                     name: "Example 1",
                     languageCode: "en",
                     content: "Some content here can be quite long",
                     contentType: .text)
        ],
        availableLanguages: [
            TemplateLanguage(code: "en", name: "English"),
            TemplateLanguage(code: "fr", name: "French")
        ],
        selectedLanguage: TemplateLanguage(code: "en", name: "English"))
    }
}
