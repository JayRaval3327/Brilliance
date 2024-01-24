// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import Combine
import SwiftUI
import MaisonKitUI

extension GenericForm {

    public struct FormView<Object>: View {
        @ObservedObject private var viewModel: ViewModel<Object>
        @State private var heightForSection: [Int: CGFloat] = [:]

        /// Creates a new GenericFormView
        /// - Parameters:
        ///   - viewModel: The generic form view model to handle the view data
        public init(viewModel: ViewModel<Object>) {
            self.viewModel = viewModel
        }

        public var body: some View {
            ResultStateViewBuilder(result: self.viewModel.page)
                .setLoadingView { page in
                    if let page {
                        self.buildContent(self.buildSections(page))
                    } else {
                        self.buildContent(self.buildSections(GenericForm.Page<Object>.loading()))
                    }
                }
                .buildContent { self.buildContent(self.buildSections($0)) }
                .scrollDismissesKeyboard(.immediately)
                .disabled(self.viewModel.isLoading)
                .onPreferenceChange(ReloadPreferenceKey.self, perform: { loadingFields in
                    if loadingFields.isEmpty { return }
                    self.viewModel.loadingFields = loadingFields
                })
        }

        @ViewBuilder
        private func buildContent<V: View>(_ content: V) -> some View {
            ScrollViewReader { proxy in
                ScrollView {
                    VStack(alignment: .leading, spacing: 0) {
                        content
                    }
                    .padding(.top, 15)
                    .environment(\.scrollViewProxy, proxy)
                }
            }
        }

        @ViewBuilder
        private func buildHeading(for page: GenericForm.Page<Object>) -> some View {
            if let heading = page.heading {
                heading.eraseToAnyView()
            }
        }

        @ViewBuilder
        private func buildSections(_ page: GenericForm.Page<Object>) -> some View {
            self.buildHeading(for: page)
                .padding(.vertical)
            ForEach(Array(0..<page.sections.count), id: \.self) { index in
                FormGroup(title: self.shouldShowSection(at: index) ? page.sections[index].title : nil) {
                    VStack(spacing: 0) {
                        if page.sections[index].fields.isEmpty {
                            AuxiliaryView(viewModel: AuxiliaryViewModel(displayableError: .emptyResult))
                        } else {
                            self.buildFields(page.sections[index].fields, sectionIndex: index)
                        }
                    }
                    // Use a mask to remove the last row of pixels of the form group.
                    // We use this to remove the last divider from a form group
                    .maskLastRowOfPixels()
                }.padding(.bottom, self.shouldShowSection(at: index) ? nil : 0)
            }.padding(.horizontal)
        }

        @ViewBuilder
        private func buildFields(_ fields: [GenericForm.Field<Object>], sectionIndex: Int) -> some View {
            VStack(spacing: 0) {
                ForEach(fields) { field in
                    let error = self.viewModel.bindingForErrorField(fieldID: field.id)
                    let view = field.makeBody(self.viewModel.data, self.viewModel.isReadOnly, error, { actionType in
                        self.viewModel.handleActionType(action: actionType)
                    })
                    self.applyRulesToView(view, fieldID: field.id)
                        .loading(self.viewModel.isFieldLoading(field))
                        .disabled(!self.viewModel.isFieldEnabled(field))
                        .eraseToAnyView()
                }
            }
            .readSize {
                guard self.heightForSection[sectionIndex] != $0.height else { return }
                self.heightForSection[sectionIndex] = $0.height
            }
        }

        private func shouldShowSection(at index: Int) -> Bool {
            return self.heightForSection[index] != 0
        }

        private func applyRulesToView(_ view: any View, fieldID: FieldID) -> any View {
            var viewToReturn = view
            guard let rules = self.viewModel.rules[fieldID] else { return viewToReturn }
            for rule in rules where rule.condition(self.viewModel.data.value, self.viewModel.previousData) {
                viewToReturn = rule.action(viewToReturn)
            }
            return viewToReturn
        }
    }
}

private extension GenericForm.Page {
    static func loading<T>() -> GenericForm.Page<T> {
        GenericForm.Page(id: "loadingPage",
                         sections: [GenericForm.Section(fields: (0..<6).map { _ in
                .init(id: UUID().uuidString, makeBody: { _, _, _, _ in
                    ReadTextFormField(fieldID: UUID().uuidString, title: "Title", value: "Mock value")
                })
        })])
    }
}
