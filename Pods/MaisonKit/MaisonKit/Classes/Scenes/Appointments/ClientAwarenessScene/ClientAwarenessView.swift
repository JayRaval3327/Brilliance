// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI
import MaisonKitUI

struct ClientAwarenessView: View {

    private enum Labels {
        // swiftlint:disable line_length
        static let errorBannerTitle = MKLocalizedString("client-awareness.view.banner.title",
                                                        comment: "A warning present in a Banner to tell that the user hasn't provided a contact channel to be able to be contacted to notify a change into their bookings")
        static let screenHeadingTitle = MKLocalizedString("client-awareness.view.heading.title",
                                                          comment: "The title that details the client awareness function about contacting client when a change is made to their bookings")
        // swiftlint:enable line_length
        static let buttonDontNotifyTitle = MKLocalizedString("client-awareness.view.button-action-row.dont-notify.title",
                                                             comment: "The title of a selectable button that is used to not notify the client about the appointment changes")
        static let buttonDontNotifyDesc = MKLocalizedString("client-awareness.view.button-action-row.dont-notify.description",
                                                            comment: "The description of a selectable button that is used to not notify the client about the appointment changes")
        static let buttonDoNotifyTitle = MKLocalizedString("client-awareness.view.button-action-row.do-notify.title",
                                                           comment: "The title of a selectable button that is used to notify the client about the appointment changes")
        static let buttonDoNotifyDesc = MKLocalizedString("client-awareness.view.button-action-row.do-notify.description",
                                                          comment: "The description of a selectable button that is used to notify the client about the appointment changes")
        static let buttonNext = MKLocalizedString("client-awareness.view.button.next-screen",
                                                  comment: "The title of the button that is used to validate selection in the screen")
    }

    @ObservedObject var viewModel: ClientAwarenessViewModel

    var body: some View {
        ResultStateViewBuilder(result: self.viewModel.outreachChannels).setLoadingView {
            self.buildClientAwarenessView(outreachChannels: nil)
        }.buildContent { outreachContent in
            self.buildClientAwarenessView(outreachChannels: outreachContent)
        }
    }

    @ViewBuilder
    private func buildClientAwarenessView(outreachChannels outreach: OutreachSelectionDisplayable?) -> some View {
        VStack(alignment: .center, spacing: 0) {
            if self.viewModel.shouldShowBanner(for: outreach) {
                Banner(title: Labels.errorBannerTitle, variant: .alert)
            }
            VStack(alignment: .center, spacing: 16) {
                HeadingFeature(title: Labels.screenHeadingTitle)
                    .frame(height: 100)
                Button(action: {
                    self.viewModel.didTapOn(.dontNotifyButton, with: outreach)
                }, label: {
                    ButtonActionRow(mainIcon: "icon-notifications-off",
                                    title: Labels.buttonDontNotifyTitle,
                                    description: Labels.buttonDontNotifyDesc,
                                    trailingIcon: .styledImage(identifier: "icon-select"),
                                    variant: self.viewModel.dontNotifyButtonVariant)
                })
                .accessibilityIdentifier("do_not_notify_button")
                .buttonStyle(.plain)
                Button(action: {
                    self.viewModel.didTapOn(.notifyButton, with: outreach)
                }, label: {
                    ButtonActionRow(mainIcon: "icon-notifications",
                                    title: Labels.buttonDoNotifyTitle,
                                    description: Labels.buttonDoNotifyDesc,
                                    trailingIcon: .styledImage(identifier: "icon-select"),
                                    variant: self.viewModel.notifyButtonVariant)
                })
                .accessibilityIdentifier("notify_button")
                .buttonStyle(.plain)
                Spacer()
                StyledButton.fullWidthPaddedButton(data: ButtonData(
                    label: Labels.buttonNext,
                    action: self.viewModel.didTapNext),
                                                   style: .primary,
                                                   isLoading: self.viewModel.isLoading)
                .accessibilityIdentifier("next_button")
            }
            .padding(.horizontal)
            .padding(.bottom)
        }
        .style("background")
    }
}
