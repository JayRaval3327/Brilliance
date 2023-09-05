// Copyright © 2020 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI
import MaisonKitUI

/// A view that shows a link to the profile, the language settings and the logout
struct SettingsView: View {

    private enum Labels {
        static let logoutActionTitle = MKLocalizedString("settings.actions.logout.title",
                                                         comment: "Title for 'logout' button in settings")
        static let myProfileActionTitle = MKLocalizedString("settings.actions.my-profile.title",
                                                            comment: "Title for 'My profile' button in settings")
        static let languagesActionTitle = MKLocalizedString("settings.actions.languages.title",
                                                            comment: "Title for 'Languages' button in settings")
        static let themesActionTitle = MKLocalizedString("settings.actions.themes.title",
                                                         comment: "Title for 'Themes' button in settings")
        static let versionFieldTitle = MKLocalizedString("settings.fields.version.title",
                                                         comment: "Title for 'Version' field in settings")
    }

    @ObservedObject private var viewModel: SettingsViewModel

    /// Creates a new `SettingsView`.
    /// - Parameter viewModel: a `SettingsViewModel` that will handle the display and the interactions with the view.
    init(viewModel: SettingsViewModel) {
        self.viewModel = viewModel
    }

    @ViewBuilder
    private var profileField: some View {
        self.buildButtonField(action: self.viewModel.didTapMyProfileButton, label: {
            FormTypeValue(title: Labels.myProfileActionTitle,
                          icon: .styledImage(identifier: "icon-right"))
        })
    }

    @ViewBuilder
    private var languagesField: some View {
        if self.viewModel.shouldShowLanguagesAction {
            self.buildButtonField(action: self.viewModel.didTapLanguagesButton, label: {
                FormTypeValue(title: Labels.languagesActionTitle,
                              icon: .styledImage(identifier: "icon-launch"))
            })
        }
    }

    @ViewBuilder
    private var themesField: some View {
        if self.viewModel.hasThemeSupport {
            self.buildButtonField(action: self.viewModel.didTapThemesButton, label: {
                FormTypeValue(title: Labels.themesActionTitle,
                              subtitle: self.viewModel.currentlySelectedTheme?.displayName,
                              icon: .styledImage(identifier: "icon-right"))
            })
        }
    }

    @ViewBuilder
    private var featureFlagsField: some View {
        #if DEBUG
        self.buildButtonField(action: self.viewModel.didTapShowFlags, label: {
            FormTypeValue(title: "Feature flags")
        })
        #endif
    }

    @ViewBuilder
    private var additionalActionsSection: some View {
        ResultStateViewBuilder(result: self.viewModel.additionalActions)
            .setLoadingView { actions in
                if let actions {
                    self.buildAdditionalActionsList(actions)
                }
            }
            .setWaitingView { }
            .buildContent { actions in
                self.buildAdditionalActionsList(actions)
            }
    }

    @ViewBuilder
    private var versionField: some View {
        self.buildField {
            FormTypeValue(title: Labels.versionFieldTitle, subtitle: AppDetails.marketingVersion)
        }
    }

    @ViewBuilder
    private var logoutField: some View {
        self.buildButtonField(action: self.viewModel.logout, label: {
            FormTypeValue(title: Labels.logoutActionTitle,
                          icon: .styledImage(identifier: "icon-logout"))
        }, state: .error, showDivider: false)
    }

    /// The main body of the `SettingsView`.
    var body: some View {
        ScrollView {
            FormGroup {
                VStack(spacing: 0) {
                    self.profileField
                    self.languagesField
                    self.themesField
                    self.featureFlagsField
                    self.additionalActionsSection
                    self.versionField
                    self.logoutField
                }.style("background")
            }
            .buttonStyle(.plain)
            .padding()
        }
        .alert(alertContext: self.$viewModel.alertContext)
    }

    @ViewBuilder
    private func buildButtonField<Label: View>(action: @escaping () -> Void,
                                               label: () -> Label,
                                               state: FormFieldState? = nil,
                                               showDivider: Bool = true) -> some View {
        self.buildField(state: state, showDivider: showDivider) {
            Button(action: action, label: {
                label().contentShape(Rectangle())
            })
        }
    }

    @ViewBuilder
    private func buildField<Content: View>(state: FormFieldState? = nil,
                                           showDivider: Bool = true,
                                           content: () -> Content) -> some View {
        FormField(state: state, showDivider: showDivider) {
            content()
                .padding(4)
        }
    }

    @ViewBuilder
    private func buildAdditionalActionsList(_ actions: [SettingsCell]) -> some View {
        ForEach(actions) { action in
            self.buildAdditionalAction(action)
        }
    }

    @ViewBuilder
    private func buildAdditionalAction(_ settingsCell: SettingsCell) -> some View {
        if let action = settingsCell.action {
            self.buildButtonField(action: {
                self.viewModel.handleActionType(action: action)
            }, label: {
                settingsCell.cellProvider()
            })
        } else {
            self.buildField(content: {
                settingsCell.cellProvider()
            })
        }
    }
}
