// Copyright © 2020 LVMH. All rights reserved.

import Foundation
import Combine
import MaisonKit
import StylableSwiftUI

struct MockClient360Adapter: Client360Adapter {
    func getClientIsContactable(clientID: String) -> AnyPublisher<Bool, Error> {
        return Just(true).setFailureType(to: Error.self).eraseToAnyPublisher()
    }

    func getClientNavigationActions(clientId: String) -> AnyPublisher<[MenuAction], Never> {
        return Just([
            .additionalInformationAction(clientId: clientId, clientName: nil),
            .notesAndPreferencesAction(clientId: clientId),
            .jewelryBoxAction(clientId: clientId)
        ]).eraseToAnyPublisher()
    }

    func getClientHeader(clientId: String) -> AnyPublisher<Result<Client360Displayable.Header, ErrorDisplayable>, Error> {
        let header = Client360Displayable.Header(
            clientId: UUID().uuidString,
            clientName: "Jessy Pinkman",
            clientLocalName: "Local Jessy Pinkman",
            segments: [Client360Displayable.HeaderTag(title: "Segment", variant: .secondary)],
            additionalInformation: [
                TypedField(id: UUID().uuidString, title: "Title", value: .datetime(Date(), .medium), icon: "icon-cart"),
                TypedField(id: UUID().uuidString, title: "Currency",
                           value: .currency(CurrencyConvertable(fractionalUnitAmount: 30000,
                                                                numberOfFractionalUnitsInMonetaryUnit: 100,
                                                                currencyCode: "EUR"),
                                            .currencyFormatter(locale: .autoupdatingCurrent, currencyCode: "EUR")),
                           icon: "icon-cart"),
                TypedField(id: UUID().uuidString, title: "Short Currency",
                           value: .currency(CurrencyConvertable(fractionalUnitAmount: 30000000,
                                                                numberOfFractionalUnitsInMonetaryUnit: 100,
                                                                currencyCode: "USD"),
                                            .shortCurrencyFormatter(locale: .autoupdatingCurrent, currencyCode: "USD")),
                           icon: "icon-cart"),
                TypedField(id: UUID().uuidString, title: "Title", value: .text(lines: ["Value over", "Multiple lines", "As an array"]), icon: "icon-cart"),
                TypedField(id: UUID().uuidString,
                           title: "Title",
                           value: .text(lines: ["Value over multiple lines because it's long and doesn't fit on one line"]),
                           icon: "icon-cart")],
            isMyCustomer: true)
        return Just(.success(header))
            .setFailureType(to: Error.self)
            .delay(for: 0.2, scheduler: DispatchQueue.main)
            .eraseToAnyPublisher()
    }

    func getClientDetails(clientId: String) -> AnyPublisher<Result<Client360Displayable.Details, ErrorDisplayable>, Error> {
        return Just(.success(Client360Displayable.Details(items: [
            FormTypedFieldSection(title: "Personal",
                                  fields: [
                                    TypedField(title: "Name", value: .text(lines: ["Mrs. Sarah Matarazzo"])),
                                    TypedField(title: "Birthdate", value: .text(lines: ["June 3rd, 1976"])),
                                    TypedField(title: "Age", value: .text(lines: ["44"])),
                                    TypedField(title: "Occupation", value: .text(lines: ["Designer"]))
                                  ]
                                 ),
            FormTypedFieldSection(title: "Contact",
                                  fields: [
                                    TypedField(title: "Primary Address",
                                               value: .text(lines: [
                                                "3 Park Heath Cottages",
                                                "Park Heath, Cheswardine",
                                                "TF9 2NR"
                                               ]), isCopyable: true),
                                    TypedField(title: "Secondary Address",
                                               value: .text(lines: [
                                                "Arkle Lodge Nursing Home",
                                                "Sprents Lane, Overton",
                                                "RG25 3HX"
                                               ])),
                                    TypedField(title: "Primary Phone", value: .text(lines: ["(855) 242-9095"]), isCopyable: true),
                                    TypedField(title: "Primary email", value: .text(lines: ["s.matarazzo@email.com"]), isCopyable: true),
                                    TypedField(title: "WhatsApp", value: .text(lines: ["smatarazzo"])),
                                    TypedField(title: "Contact Preferences", value: .text(lines: ["WhatsApp"]))
                                  ]
                                 ),
            FormTypedFieldSection(title: "Additional Information",
                                  fields: [
                                    TypedField(title: "Primary Boutique", value: .text(lines: ["5th Avenue, New York"])),
                                    TypedField(title: "Preferred Client Advisor", value: .text(lines: ["Julie Maniscalco"])),
                                    TypedField(title: "Last Contacted Date", value: .text(lines: ["May 23, 2020"])),
                                    TypedField(title: "Client ID Number", value: .text(lines: ["Y32143288547123"]))
                                  ]
                                 )
        ])))
        .setFailureType(to: Error.self)
        .delay(for: 0.2, scheduler: DispatchQueue.main)
        .eraseToAnyPublisher()
    }

    func getKpi(clientId: String) -> AnyPublisher<Result<Client360Displayable.KPI, ErrorDisplayable>, Error> {
        return Just(.success(Client360Displayable.KPI(kpiDisplayables: [
            .nps(value: 4, maximumValue: 10, stylistVariant: "1"),
            .typedField(TypedField(title: "Title1", value: .datetime(Date(), .short))),
            .typedField(TypedField(title: "Title2", value: .currency(CurrencyConvertable(fractionalUnitAmount: 30000,
                                                                                         numberOfFractionalUnitsInMonetaryUnit: 100,
                                                                                         currencyCode: "EUR"),
                                                                     .currencyFormatter(locale: .autoupdatingCurrent,
                                                                                        currencyCode: "EUR")))),
            .typedField(TypedField(title: "Title2", value: .currency(CurrencyConvertable(fractionalUnitAmount: 30000000,
                                                                                         numberOfFractionalUnitsInMonetaryUnit: 100,
                                                                                         currencyCode: "EUR"),
                                                                     .shortCurrencyFormatter(locale: .autoupdatingCurrent,
                                                                                             currencyCode: "EUR")))),
            .typedField(TypedField(value: .text(lines: ["Some", "Data"]))),
            .typedField(TypedField(value: .text(lines: ["Some", "Data"])))])))
        .setFailureType(to: Error.self)
        .delay(for: 0.2, scheduler: DispatchQueue.main)
        .eraseToAnyPublisher()
    }

    func getTimeline(clientId: String) -> AnyPublisher<Result<TimelineDisplayable, ErrorDisplayable>, Error> {
        let sections = [
            TimelineDisplayable.Section(title: "Transaction items", items: getTransactionTimelineItems()),
            TimelineDisplayable.Section(title: "Other items", items: getOtherTimelineItems()),
            TimelineDisplayable.Section(title: "Manual event items", items: getManualTimlineItems()),
            TimelineDisplayable.Section(title: "Some section title", items: (0..<4).map { _ in
                return TimelineItemDisplayable(id: UUID().uuidString,
                                               filterId: "mock",
                                               date: Date(),
                                               title: "Some title")
            }),
            TimelineDisplayable.Section(title: "NPS items", items: getNPSTimelineItems())
        ]
        let filters = [
            TimelineDisplayable.Filter.outreach,
            TimelineDisplayable.Filter.consultation,
            TimelineDisplayable.Filter.transaction,
            TimelineDisplayable.Filter.nps,
            TimelineDisplayable.Filter.newsletter,
            TimelineDisplayable.Filter.importantDate,
            TimelineDisplayable.Filter(id: "123-456", name: "Example"),
            TimelineDisplayable.Filter(id: "654-321", name: "Mock")
        ]
        return Just(.success(TimelineDisplayable(sections: sections, filters: filters)))
            .setFailureType(to: Error.self)
            .delay(for: 3, scheduler: DispatchQueue.main) // more time to fetch timeline so we can notice the changes on the loader
            .eraseToAnyPublisher()
    }

    func getNotes(clientId: String) -> AnyPublisher<Result<Client360Displayable.Notes, ErrorDisplayable>, Error> {
        return Just(.success(Client360Displayable.Notes(items: [
            NoteDisplayable(id: UUID().uuidString,
                            advisorNameField: TypedField(value: .text(lines: ["Walter White"]), icon: "icon-associate"),
                            storeNameField: TypedField(value: .text(lines: ["Paris Store"]), icon: "icon-location"),
                            dateField: MaisonKit.TypedValue.text(lines: ["September, 10th, 2019"]),
                            content: "Note content text")
        ])))
        .setFailureType(to: Error.self)
        .delay(for: 0.2, scheduler: DispatchQueue.main)
        .eraseToAnyPublisher()
    }

    func getPreferences(clientId: String) -> AnyPublisher<Result<Client360Displayable.Preferences, ErrorDisplayable>, Error> {
        return Just(.success(Client360Displayable.Preferences(items: [TypedField(value: .text(lines: ["Some", "Data"])),
                                                                      TypedField(value: .text(lines: ["Some", "Data"])),
                                                                      TypedField(value: .text(lines: ["Some", "Data"]))])))
        .setFailureType(to: Error.self)
        .delay(for: 0.2, scheduler: DispatchQueue.main)
        .eraseToAnyPublisher()
    }

    func getAvailableTimelineActions(clientId: String) -> AnyPublisher<Result<[ContextualAction], ErrorDisplayable>, Error> {
        let simpleAction = ContextualAction(localizedTitle: "Some event", action: {
            // Do something and refresh the timeline after that
        })
        let emptySceneAction = MenuAction(localizedTitle: "Open any screen",
                                          preferredPresentationStyle: .modal,
                                          sceneFactory: { _ in
            return EmptyScene()
        })
        let actions: [MenuAction] = [
            .createTimelineClientEventAction(clientID: clientId,
                                             eventType: TimelineClientEventType(id: "post", title: "Contacted by Post")),
            .createTimelineClientEventAction(clientID: clientId,
                                             eventType: TimelineClientEventType(id: "visit", title: "Store Visit")),
            simpleAction,
            emptySceneAction
        ]
        return Just(.success(actions))
            .setFailureType(to: Error.self)
            .delay(for: 0.2, scheduler: DispatchQueue.main)
            .eraseToAnyPublisher()
    }

    func confirmTimelineItem(interactionID: String, action: TimelineEntryConfirmationAction) -> VoidResultPublisher {
        switch action {
        case .confirm:
            return Just(.success(()))
                .setFailureType(to: Error.self)
                .delay(for: 1, scheduler: DispatchQueue.main)
                .eraseToAnyPublisher()
        case .deny:
            return Just(.failure(ErrorDisplayable(localizedDescription: "Error")))
                .setFailureType(to: Error.self)
                .delay(for: 1, scheduler: DispatchQueue.main)
                .eraseToAnyPublisher()
        }
    }
}

private func getTransactionTimelineItems() -> [TimelineItemDisplayable] {
    return [
        .inStoreTransactionItem(id: UUID().uuidString,
                                date: Date(),
                                totalAmount: CurrencyConvertable(fractionalUnitAmount: 10000,
                                                                 numberOfFractionalUnitsInMonetaryUnit: 100,
                                                                 currencyCode: "EUR"),
                                advisorName: "The adviser name"),
        .virtualTransactionItem(id: UUID().uuidString,
                                date: Date(),
                                websiteAddress: "www.website.com",
                                totalAmount: CurrencyConvertable(fractionalUnitAmount: 20000,
                                                                 numberOfFractionalUnitsInMonetaryUnit: 100,
                                                                 currencyCode: "EUR"),
                                productImages: [.system(name: "star"), .system(name: "star"), .system(name: "star")]),
        .payByLinkTransactionItem(id: UUID().uuidString,
                                  date: Date(),
                                  totalAmount: CurrencyConvertable(fractionalUnitAmount: 30000,
                                                                   numberOfFractionalUnitsInMonetaryUnit: 100,
                                                                   currencyCode: "EUR"),
                                  advisorName: "The adviser name",
                                  storeName: "The store name",
                                  productImages: [.system(name: "star"), .system(name: "star"), .system(name: "star")])
    ]
}

private func getManualTimlineItems() -> [TimelineItemDisplayable] {
    return [
        .outreachEventItem(id: UUID().uuidString,
                           date: Date(),
                           showTime: true,
                           eventType: TimelineClientEventType(id: "post", title: "Contacted by post"),
                           attributes: [TypedField(value: .text(lines: ["The notes"]), icon: "icon-template")],
                           advisorName: "The adviser name",
                           storeName: "The store name"),
        .transactionEventItem(id: UUID().uuidString,
                              date: Date(),
                              showTime: true,
                              eventType: TimelineClientEventType(id: "pickup", title: "Store pick-up"),
                              attributes: [TypedField(value: .text(lines: ["The notes"]), icon: "icon-template")],
                              advisorName: "The adviser name",
                              storeName: "The store name"),
        .consultationEventItem(id: UUID().uuidString,
                               date: Date(),
                               showTime: true,
                               eventType: TimelineClientEventType(id: "storeVisit", title: "Store Visit"),
                               attributes: [TypedField(value: .text(lines: ["The notes"]), icon: "icon-template")],
                               advisorName: "The adviser name",
                               storeName: "The store name"),
        .manualEventItem(id: UUID().uuidString,
                         filterID: "Other",
                         title: "Other manual event",
                         date: Date(),
                         showTime: true,
                         eventType: TimelineClientEventType(id: "storeVisit", title: "Store Visit"),
                         attributes: [TypedField(value: .text(lines: ["The notes"]), icon: "icon-template")],
                         advisorName: "The adviser name",
                         storeName: "The store name")
    ]
}

// swiftlint:disable:next function_body_length
private func getOtherTimelineItems() -> [TimelineItemDisplayable] {
    return [
        .curationTimelineItem(id: UUID().uuidString,
                              filterId: "Curation",
                              date: Date(),
                              channel: "Email",
                              advisorName: "The adviser name",
                              storeName: "The store name",
                              curationAssets: [
                                .image(source: .url(URL(string: "https://source.unsplash.com/random")!)),
                                .video(
                                    source: .url(URL(string: "https://www.fred.com/videos/pw/animation-collier-pw-core.mp4")!),
                                    preview: .url(URL(string: "https://source.unsplash.com/random")!))
                              ]),
        .consultationItem(id: UUID().uuidString,
                          date: Date(),
                          consultationType: .inStore,
                          timeRange: TimeRange(startTime: Date(), duration: TimeInterval(300)),
                          advisorName: "The adviser name",
                          storeName: "The store name"),
        .consultationItem(id: UUID().uuidString,
                          date: Date(),
                          consultationType: .virtual,
                          timeRange: TimeRange(startTime: Date(), endTime: nil),
                          advisorName: "The adviser name",
                          storeName: "The store name"),
        .importantDateItem(id: UUID().uuidString,
                           date: Date(),
                           eventName: "Important date"),
        .newsletterItem(id: UUID().uuidString,
                        title: "Newsletter title",
                        date: Date(),
                        subject: "Newsletter subject",
                        sentBy: "Sent by"),
        .outreachItem(id: UUID().uuidString,
                      date: Date(),
                      channelName: "Email",
                      advisorName: "The adviser name",
                      storeName: "The store name",
                      templateTitle: "Template title",
                      requireConfirmation: true),
        .postalItem(id: UUID().uuidString,
                    date: Date(),
                    notes: "The notes",
                    advisorName: "The adviser name",
                    storeName: "The store name"),
        .productShareItem(id: UUID().uuidString,
                          date: Date(),
                          channel: "WhatsApp",
                          productName: "The product name",
                          advisorName: "The adviser name",
                          storeName: "The store name",
                          productImages: [.system(name: "star"), .system(name: "star"), .system(name: "star")]),
        .payByLinkItem(id: "link-id",
                       date: Date(),
                       totalAmount: CurrencyConvertable(fractionalUnitAmount: 30000,
                                                        numberOfFractionalUnitsInMonetaryUnit: 100,
                                                        currencyCode: "EUR"),
                       numberOfItems: 5,
                       advisorName: "The adviser name",
                       status: MaisonKit.TransactionStatus.pending,
                       storeName: "The store name",
                       productImages: [.system(name: "star"), .system(name: "star"), .system(name: "star")]),
        // Show images and videos in timeline
        TimelineItemDisplayable(id: UUID().uuidString,
                                filterId: .transaction,
                                date: Date(),
                                title: "Videos and images",
                                subtitle: "Are shown here",
                                footer: nil,
                                tag: nil,
                                mediaItems: [
                                    .image(source: .url(URL(string: "https://source.unsplash.com/random")!)),
                                    .video(
                                        source: .url(URL(string: "https://www.fred.com/videos/pw/animation-collier-pw-core.mp4")!),
                                        preview: .url(URL(string: "https://source.unsplash.com/random")!))
                                ],
                                detail: .empty,
                                action: nil)

    ]
}

private func getNPSTimelineItems() -> [TimelineItemDisplayable] {
    return (1...10).map {
        .npsItem(id: UUID().uuidString,
                 date: Date(),
                 score: NPSScore(value: $0, maximumValue: 10, identifierVariant: "\($0)"),
                 source: .postWebDelivery)
    }
}
