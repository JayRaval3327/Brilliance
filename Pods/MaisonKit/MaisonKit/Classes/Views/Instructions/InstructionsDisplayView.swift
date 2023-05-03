// Copyright © 2021 LVMH. All rights reserved.

import SwiftUI

struct InstructionsDisplayView<Footer: View>: View {

    struct ButtonConfiguration {
        let buttonTitle: String
        let buttonIsLoading: Bool
        let buttonIdentifier: ButtonIdentifier
        let onButtonTapped: () -> Void

        internal init(buttonTitle: String,
                      buttonIsLoading: Bool,
                      buttonIdentifier: ButtonIdentifier = .primary,
                      onButtonTapped: @escaping () -> Void) {
            self.buttonTitle = buttonTitle
            self.buttonIsLoading = buttonIsLoading
            self.buttonIdentifier = buttonIdentifier
            self.onButtonTapped = onButtonTapped
        }
    }

    @Environment(\.isModalPresentationStyle) private var isPresentedModally

    private let icon: ImageSource?
    private let title: String
    private let subtitle: String?
    private let footerView: (() -> Footer)?
    private let instructionsVariant: String?
    private let instructionsDisplayable: InstructionsDisplayable?
    private let buttonConfiguration: ButtonConfiguration?

    init(icon: ImageSource?,
         title: String,
         subtitle: String?,
         instructionsDisplayable: InstructionsDisplayable?,
         instructionsVariant: String? = nil,
         buttonConfiguration: ButtonConfiguration? = nil,
         footerView: (() -> Footer)? = nil) {
        self.icon = icon
        self.title = title
        self.subtitle = subtitle
        self.footerView = footerView
        self.instructionsDisplayable = instructionsDisplayable
        self.instructionsVariant = instructionsVariant
        self.buttonConfiguration = buttonConfiguration
    }

    var body: some View {
        VStack(spacing: 0) {
            ScrollView {
                VStack(spacing: 0) {
                    Spacer(minLength: 10)
                    AuxiliaryView(viewModel: AuxiliaryViewModel(imageSource: self.icon,
                                                                title: self.title,
                                                                subtitle: self.subtitle),
                                  automaticallyCenterInView: false)

                    if let instructionsDisplayable = self.instructionsDisplayable {
                        Spacer().frame(minHeight: 10, maxHeight: 20)
                        InstructionItemBlockView(displayable: instructionsDisplayable, variant: self.instructionsVariant)
                            .padding(.horizontal) // Designs show this as having a double padding
                    }
                    Spacer()
                }
            }
            self.footerView?().padding(.bottom, 20)
            if let buttonConfiguration {
                self.buildContinueButton(buttonConfiguration)
            }
        }
    }

    @ViewBuilder
    private func buildContinueButton(_ buttonConfiguration: ButtonConfiguration) -> some View {
        StyledButton.fullWidthPaddedButton(data: ButtonData(label: buttonConfiguration.buttonTitle,
                                                            action: buttonConfiguration.onButtonTapped),
                                           style: buttonConfiguration.buttonIdentifier,
                                           isLoading: buttonConfiguration.buttonIsLoading)
    }
}

extension InstructionsDisplayView where Footer == Never {
    init(icon: ImageSource?,
         title: String,
         subtitle: String?,
         instructionsDisplayable: InstructionsDisplayable?,
         instructionsVariant: String? = nil,
         buttonConfiguration: ButtonConfiguration? = nil) {
        self.icon = icon
        self.title = title
        self.subtitle = subtitle
        self.instructionsDisplayable = instructionsDisplayable
        self.footerView = nil
        self.instructionsVariant = instructionsVariant
        self.buttonConfiguration = buttonConfiguration
    }
}
