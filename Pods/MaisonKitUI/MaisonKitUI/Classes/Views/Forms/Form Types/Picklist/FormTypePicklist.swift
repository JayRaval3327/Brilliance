// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// A form type that shows an inline picklist which uses a `Menu` to display its options.
public struct FormTypePicklist<Selection: Identifiable, TrailingIcon: View>: View {

    @Environment(\.isEnabled) private var isEnabled
    @Environment(\.picklistStyle) private var style
    @Environment(\.onPicklistTappedHandler) private var tapHandler

    private enum SelectionTitleClosure {
        case single((Selection?) -> String?)
        case multi(([Selection]) -> String?)
        case `static`(String?)
    }

    // Depending on what initializer is used, we use one of these two bindings
    @Binding private var selection: Selection?
    @Binding private var multiSelection: [Selection]
    private var isMultiSelect: Bool
    private let options: [Selection]
    private let title: String
    private let titleForSelection: SelectionTitleClosure
    private let titleForOption: (Selection) -> String
    private let icon: ImageSource?
    private let badge: String?
    private let trailingIcon: TrailingIcon?
    private let hasOptions: Bool

    /// Creates a new `FormTypePicklist` with the given parameters for multiple selection
    /// - Parameters:
    ///   - selection: a binding of the selected options
    ///   - options: An array of options for selecting.
    ///   - titleForOption: a closure to get the title to display for each option passed in
    ///   - titleForSelection: a closure to get the title to display in the trailing edge of the field for the selected value.
    ///   - title: The title to display in the leading edge of the field.
    ///   - icon: Optional. An icon to display on the leading edge of the label. Defaults to `nil`.
    ///   - badge: Optional. A badge displayed next to the title. Defaults to `nil`.
    ///   - trailing: A view  to display on the trailing edge of the form type.
    public init(selection: Binding<Selection?>,
                options: [Selection],
                titleForOption: @escaping (Selection) -> String,
                titleForSelection: @escaping (Selection?) -> String?,
                title: String,
                icon: ImageSource? = nil,
                badge: String? = nil,
                @ViewBuilder trailing: (() -> TrailingIcon)) {
        self._selection = selection
        self._multiSelection = .constant([])
        self.isMultiSelect = false
        self.options = options
        self.title = title
        self.titleForSelection = .single(titleForSelection)
        self.titleForOption = titleForOption
        self.icon = icon
        self.badge = badge
        self.trailingIcon = trailing()
        self.hasOptions = true
    }

    /// Creates a new `FormTypePicklist` with the given parameters for multiple selection
    /// - Parameters:
    ///   - selection: a binding of the selected options
    ///   - options: An array of options for selecting.
    ///   - titleForOption: a closure to get the title to display for each option passed in
    ///   - titleForSelection: a closure to get the title to display in the trailing edge of the field for the selected value.
    ///   - title: The title to display in the leading edge of the field.
    ///   - icon: Optional. An icon to display on the leading edge of the label. Defaults to `nil`.
    ///   - badge: Optional. A badge displayed next to the title. Defaults to `nil`.
    ///   - trailing: A view  to display on the trailing edge of the form type.
    public init(selection: Binding<[Selection]>,
                options: [Selection],
                titleForOption: @escaping (Selection) -> String,
                titleForSelection: @escaping ([Selection]) -> String?,
                title: String,
                icon: ImageSource? = nil,
                badge: String? = nil,
                @ViewBuilder trailing: (() -> TrailingIcon)) {
        self._selection = .constant(nil)
        self._multiSelection = selection
        self.isMultiSelect = true
        self.options = options
        self.title = title
        self.titleForSelection = .multi(titleForSelection)
        self.titleForOption = titleForOption
        self.icon = icon
        self.badge = badge
        self.trailingIcon = trailing()
        self.hasOptions = true
    }

    public var body: some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(for: "form-type-picklist",
                                                            variant: self.isEnabled ? nil : FormTypeState.disabled)) {
            HStack(spacing: 0) {
                if let icon {
                    MaisonKitImage(source: icon)
                        .frame(width: 30, height: 30)
                    Spacer().frame(width: 8)
                }
                if let tapHandler {
                    self.picklistLabel
                        .onTapGesture {
                            tapHandler()
                    }
                } else if !self.hasOptions {
                    self.picklistLabel
                } else {
                    self.pulldownMenu
                }
            }.padding(.vertical, 2)
        }
    }

    @ViewBuilder
    private var pulldownMenu: some View {
        PulldownMenu(options: self.options,
                     titleForOption: self.titleForOption,
                     iconForOption: { option in
            if self.isMultiSelect {
                return self.multiSelectIDs.contains(option.id) ? .styledImage(identifier: "icon-check") : nil
            } else {
                return self.selection?.id == option.id ? .styledImage(identifier: "icon-check") : nil
            }
        }, onSelectedOption: { option in
            if self.isMultiSelect {
                if let index = self.multiSelectIDs.firstIndex(of: option.id) {
                    self.multiSelection.remove(at: index)
                } else {
                    self.multiSelection.append(option)
                }
            } else {
                self.selection = self.selection?.id == option.id ? nil : option
            }
        }, label: {
            self.picklistLabel
        })
    }

    private var multiSelectIDs: [Selection.ID] {
        return self.multiSelection.map { $0.id }
    }

    @ViewBuilder
    private var picklistLabel: some View {
        self.style.makeBody(configuration: FormTypePicklistStyleConfiguration(
            title: FormTypePicklistStyleConfiguration.Title(text: self.title),
            subtitle: self.subtitle,
            badge: self.badge.map {
                return FormTypePicklistStyleConfiguration.BadgeView(text: $0)
            },
            icon: self.trailingIcon.map { FormTypePicklistStyleConfiguration.Icon(icon: $0) }))
        .eraseToAnyView()
        .contentShape(Rectangle())
    }

    private var subtitle: FormTypePicklistStyleConfiguration.Subtitle? {
        let subtitleStr = {
            switch self.titleForSelection {
            case .single(let closure):
                return closure(self.selection)
            case .multi(let closure):
                return closure(self.multiSelection)
            case .static(let staticSubtitle):
                return staticSubtitle
            }
        }()
        return subtitleStr.map { FormTypePicklistStyleConfiguration.Subtitle(text: $0) }
    }
}

public extension FormTypePicklist where Selection == Never, TrailingIcon == MaisonKitImage {
    /// Creates a new `FormTypePicklist` with the given static parameters without having the picklist options
    /// - Parameters:
    ///   - title: The title to display in the leading edge of the field.
    ///   - subtitle: The title to display.
    ///   - icon: Optional. An icon to display on the leading edge of the label. Defaults to `nil`.
    ///   - badge: Optional. A badge displayed next to the title. Defaults to `nil`.
    ///   - trailingIcon: Optional. An icon to display on the trailign edge of the form type. Defaults to `nil`.
    init(title: String,
         subtitle: String? = nil,
         icon: ImageSource? = nil,
         badge: String? = nil,
         trailingIcon: ImageSource? = nil) {
        self._selection = .constant(nil)
        self._multiSelection = .constant([])
        self.title = title
        self.titleForSelection = .static(subtitle)
        self.icon = icon
        self.badge = badge
        self.trailingIcon = trailingIcon.map { MaisonKitImage(source: $0) }
        self.hasOptions = false
        self.isMultiSelect = false
        self.options = []
        self.titleForOption = { $0 }
    }
}

public extension FormTypePicklist where Selection == Never {
    /// Creates a new `FormTypePicklist` with the given static parameters without having the picklist options
    /// - Parameters:
    ///   - title: The title to display in the leading edge of the field.
    ///   - subtitle: The title to display.
    ///   - icon: Optional. An icon to display on the leading edge of the label. Defaults to `nil`.
    ///   - badge: Optional. A badge displayed next to the title. Defaults to `nil`.
    ///   - trailing: A view  to display on the trailing edge of the form type.
    init(title: String,
         subtitle: String? = nil,
         icon: ImageSource? = nil,
         badge: String? = nil,
         @ViewBuilder trailing: (() -> TrailingIcon)) {
        self._selection = .constant(nil)
        self._multiSelection = .constant([])
        self.title = title
        self.titleForSelection = .static(subtitle)
        self.icon = icon
        self.badge = badge
        self.trailingIcon = trailing()
        self.hasOptions = false
        self.isMultiSelect = false
        self.options = []
        self.titleForOption = { $0 }
    }
}

#if DEBUG

struct Option: Identifiable, Hashable {
    let id = UUID()
    let title: String
}

struct FormTypePicklist_Previews: PreviewProvider {

    final class ViewModel: ObservableObject {
        let options = [
            Option(title: "Hello"),
            Option(title: "World"),
            Option(title: "Hello 2"),
            Option(title: "World 2")
        ]
    }

    struct ParentView: View {

        @State private var selection1: Option?
        @State private var selection2: Option?
        @State private var selection3: Option?
        @State private var multiSelect: [Option] = []
        @StateObject private var viewModel = ViewModel()

        var body: some View {
            VStack {
                FormTypePicklist(selection: self.$selection1,
                                 options: self.viewModel.options,
                                 titleForOption: { $0.title },
                                 titleForSelection: { selection in
                    return selection?.title
                },
                                 title: "Title",
                                 icon: .system(name: "star"),
                                 badge: nil)
                FormTypePicklist(selection: self.$selection2,
                                 options: self.viewModel.options,
                                 titleForOption: { $0.title },
                                 titleForSelection: { selection in
                    return selection?.title
                },
                                 title: "Title",
                                 icon: .system(name: "star"),
                                 badge: "(2)")
                FormTypePicklist(selection: self.$selection3,
                                 options: self.viewModel.options,
                                 titleForOption: { $0.title },
                                 titleForSelection: { selection in
                    return selection?.title
                },
                                 title: "Title",
                                 icon: .system(name: "star"),
                                 badge: "2",
                                 trailingIcon: .styledImage(identifier: "icon-pick"))
                .formTypePicklistStyle(.stacked)
                FormTypePicklist(selection: self.$multiSelect,
                                 options: self.viewModel.options,
                                 titleForOption: { $0.title },
                                 titleForSelection: { selection in
                    return selection.map { $0.title }.joined(separator: ", ")
                },
                                 title: "Title",
                                 icon: .system(name: "star"),
                                 badge: "2",
                                 trailingIcon: .styledImage(identifier: "icon-pick"))
                .formTypePicklistStyle(.stacked)
                FormTypePicklist(title: "Title",
                                 subtitle: "Static subtitle",
                                 icon: .system(name: "star"),
                                 badge: "2",
                                 trailingIcon: .styledImage(identifier: "icon-right"))
                FormTypePicklist(title: "Title",
                                 subtitle: "Static subtitle",
                                 icon: .system(name: "star"),
                                 badge: "2",
                                 trailingIcon: .styledImage(identifier: "icon-right"))
                .formTypePicklistStyle(.stacked)
            }
        }
    }

    static var previews: some View {
        ParentView()
            .padding(.horizontal)
            .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
