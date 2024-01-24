// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import SwiftUI
import MaisonKitUI

struct TransactionPaymentInformationView: View {

    private enum Labels {
        static let statusTitle = MKLocalizedString("client360.transactions.sections.pay-by-link.status.title",
                                                   comment: "The title of the line item that displays the payment status")
        static let paymentIdTitle = MKLocalizedString("client360.transactions.sections.pay-by-link.paymentId.title",
                                                      comment: "The title of the line item that displays the payment ID")
    }

    let data: TransactionPaymentInformation

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Info(label: Labels.statusTitle, value: self.data.status)
            Info(label: Labels.paymentIdTitle, value: self.data.paymentId)
            Info(icon: .styledImage(identifier: "icon-copy"), value: self.data.paymentLink.absoluteString)
                .onTapGesture {
                    UIPasteboard.general.copyToPasteboard(self.data.paymentLink.absoluteString,
                                                          toastMessage: UIPasteboard.Labels.valueCopiedGenericString)
                }
        }
    }
}
