// Copyright © 2020 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI
import MessageUI
import MaisonKitUI

/// A view that shows the different informations of the logged in user
/// Also gives the ability to contact someone to update the informations.
struct MyProfileView: View {

    private enum Labels {
        static let emptyProfileTitle = MKLocalizedString("profile.empty.title", comment: "The title of the view to show when the user's profile has no data")
        static let emptyProfileSubtitle = MKLocalizedString("profile.empty.subtitle", comment: "The subtitle of the view to show when the user's profile has no data")
    }

    @ObservedObject private var viewModel: MyProfileViewModel

    init(viewModel: MyProfileViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        ScrollViewReader { proxy in
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    self.form
                }
                .padding(.top, 15)
                .environment(\.scrollViewProxy, proxy)
                if let contact = self.viewModel.contactInformation {
                    ProfileContactView(textDetails: contact.information, email: contact.email, onTap: self.viewModel.didTapContact)
                        .padding([.top, .horizontal])
                        .padding(.horizontal)
                }
            }
        }
    }

    @ViewBuilder
    private var form: some View {
        FormGroup {
            Group {
                if self.viewModel.fields.isEmpty {
                    AuxiliaryView(viewModel: .emptyDataModel(title: Labels.emptyProfileTitle,
                                                             subtitle: Labels.emptyProfileSubtitle))
                } else {
                    ForEach(self.viewModel.fields) { field in
                        field.makeBody(self.viewModel.data, true, .constant(nil), { actionType in
                            self.viewModel.handleActionType(action: actionType)
                        }).eraseToAnyView()
                    }
                }
            }
            .style("background")
            // Use a mask to remove the last row of pixels of the form group.
            // We use this to remove the last divider from a form group
            .maskLastRowOfPixels()
        }.padding(.horizontal)
    }
}
