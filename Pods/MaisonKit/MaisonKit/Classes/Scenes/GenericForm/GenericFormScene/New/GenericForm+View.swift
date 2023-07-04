// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import Combine
import SwiftUI
import MaisonKitUI
import StylableSwiftUI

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
                    if let page = page {
                        self.buildContent(self.buildSections(page))
                    } else {
                        self.buildContent(self.buildLoadingFields())
                    }
                }
                .buildContent { self.buildContent(self.buildSections($0)) }
                .style("background")
                .resignKeyboardOnDragGesture()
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
                    LazyVStack(alignment: .leading, spacing: 0) {
                        content
                    }
                    .padding(.top, 15)
                    .environment(\.scrollViewProxy, proxy)
                }
            }
        }

        @ViewBuilder
        private func buildHeading(for page: GenericForm.Page<Object>) -> some View {
            // TODO: Move this into MaisonKitUI after Constantinos has fixed the design (it should not have a variant)
            if let title = page.title {
                StylableGroup(StylistIdentifier.buildFullIdentifier(for: "heading", variant: "feature")) {
                    Text(title)
                        .frame(maxWidth: .infinity)
                        .style("title")
                }
            }
        }

        @ViewBuilder
        private func buildSections(_ page: GenericForm.Page<Object>) -> some View {
            self.buildHeading(for: page)
                .padding(.vertical)
            ForEach(Array(0..<page.sections.count), id: \.self) { index in
                FormGroup {
                    VStack(spacing: 0) {
                        if self.shouldShowSection(at: index), let title = page.sections[index].title {
                            FormField {
                                FormTypeTitle(title: title)
                                    .padding(.horizontal, 10)
                            }
                        }
                        if page.sections[index].fields.isEmpty {
                            AuxiliaryView(viewModel: AuxiliaryViewModel(displayableError: .emptyResult))
                        } else {
                            self.buildFields(page.sections[index].fields, sectionIndex: index)
                        }
                    }.style("background")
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
                        .loading(self.viewModel.loadingFields.contains(field.id))
                        // If there are fields that are loading, and this one is not one of them then this field should be disabled
                        .disabled(!self.viewModel.loadingFields.isEmpty && !self.viewModel.loadingFields.contains(field.id))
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

private extension GenericForm.FormView {
    @ViewBuilder
    func buildLoadingFields() -> some View {
        ForEach(0..<6) { _ in
            TextFormField<AnyFormData>(fieldID: UUID().uuidString,
                                       subject: CurrentValueSubject(AnyFormData(data: [:])),
                                       title: "Title",
                                       validator: nil,
                                       placeholder: nil,
                                       keyboardType: .default,
                                       textInputAutocapitalization: nil,
                                       keyPath: \.loading,
                                       isMultiline: false,
                                       error: .constant(nil))
        }
    }
}

struct SizePreferenceKey: PreferenceKey {
    static var defaultValue: CGSize = .zero
    static func reduce(value: inout CGSize, nextValue: () -> CGSize) { }
}

extension View {
    func readSize(onChange: @escaping (CGSize) -> Void) -> some View {
        self.background(
            GeometryReader { geometryProxy in
                Color.clear
                    .preference(key: SizePreferenceKey.self, value: geometryProxy.size)
            }
        )
        .onPreferenceChange(SizePreferenceKey.self, perform: onChange)
    }
}
