//
//  LocalizationOverride.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 10/07/2023.
//

import Foundation
import MaisonKit

/// This struct is just for the localization script to override the localization that already exist in IS, in our localizable file.
/// If you want to override a localization that exists in IS, just copy the declaration here, and run this script
/// `./scripts/localize.py "tiffany-clienteling-ios/Supporting Files/en.lproj/Localizable.strings" "./tiffany-clienteling-ios" --verbose`
/// in terminal, it will generate these keys, then in Localizable file change to your translation.
struct LocalizationOverride {
    let clientListsTitle = MKLocalizedString("client-lists.navigationBar.title",
                                                    comment: "The title of the client lists screen")
    let specialDateTitle = MKLocalizedString("client360.timeline.important-date.title",
                                                    comment: "The default title to show on the timeline item for an important date")
    let specialDateFilterTitle = MKLocalizedString("client360.timeline.filters.important-date.title",
                                                          comment: "Title for the important date filter type")
    let additionalInfoTitle = MKLocalizedString("client360.actions.additional-information.title",
                                  comment: "The title of the client 360 action for additional information")
    let serviceFieldTitle = MKLocalizedString("appointment-form.field.service.title",
                                                     comment: "Title for appointment form service field")
    let transactionDetailsTitle = MKLocalizedString("client360.transactions.title", comment: "Title for the transactions screen")
    let consultationTimelineItemTitle = MKLocalizedString("client360.timeline.consultation.title",
                                                                 comment: "The default title to show on the timeline item for a consultation")
    let consultationFilterTitle = MKLocalizedString("client360.timeline.filters.consultation.title",
                                                    comment: "Title for the consultation filter type")
    static let homeTitle = MKLocalizedString("home.navigationBar.title",
                                             comment: "The title of the home screen")
    static let homeSearchPlaceholderTitle = MKLocalizedString("home.navigation-bar.search.placeholder.title",
                                                              comment: "The title of the placeholder for searching clients globally")
    static let addAnEvent = MKLocalizedString("client360.actions.add-an-event.title",
                                              comment: "The title for the 'Add an event' action sheet")
    private enum KPISHomeLabels {
        static let retryButtonText = MKLocalizedString("widgets.kpi.buttons.retry.label",
                                                       comment: "Retry button label of the KPI widget")
        static let emptyKPIsTitle = MKLocalizedString("widgets.kpis.empty.title",
                                                      comment: "The title to show when there is no data in the kpi widget")
        static let emptyKPIsSubtitle = MKLocalizedString("widgets.kpis.empty.subtitle",
                                                         comment: "The subtitle to show when there is no data in the kpi widget")
    }
    private enum AppointmentsHomeLabels {
        static let viewAllButtonTitle = MKLocalizedString("widgets.appointments.see-all.title",
                                                          comment: "The text for the see all button title in appointments widget")
        static let retryButtonText = MKLocalizedString("widgets.appointments.buttons.retry.text",
                                                       comment: "The retry button text for appointment widget")
        static let emptyAppointmentsTitle = MKLocalizedString("widgets.appointments.empty.title",
                                                              comment: "The title to show when there are no appointments in the appointments widget")
        static let emptyAppointmentsSubtitle = MKLocalizedString("widgets.appointments.empty.subtitle",
                                                                 comment: "The subtitle to show when there are no appointments in the appointments widget")
    }
    private enum NewsHomeLabels {
        static let retryButtonText = MKLocalizedString("widgets.news.buttons.retry.label",
                                                       comment: "Retry button label of the news widget")
        static let emptyNewsTitle = MKLocalizedString("widgets.news.empty.title",
                                                      comment: "The title to show when there are no articles in the news widget")
        static let emptyNewsSubtitle = MKLocalizedString("widgets.news.empty.subtitle",
                                                         comment: "The subtitle to show when there are no articles in the news widget")
    }
    
    let opportunityFilterAmountFrom = MKLocalizedString("opportunity.translationKey.fromAmount", comment: "filter for the from amount in opportunity")
    let opportunityFilterAmountTo = MKLocalizedString("opportunity.translationKey.toAmount", comment: "filter for the to amount in opportunity")
    let opportunityFilterAmountFromPlaceholder = MKLocalizedString("opportunity.placeholder.fromAmount", comment: "filter for the from amount in opportunity")
    let opportunityFilterAmountToPlaceholder = MKLocalizedString("opportunity.placeholder.toAmount", comment: "filter for the from amount in opportunity")
    let inactive = MKLocalizedString("client.label.inactive", comment: "client 360 inactive header label")
}
