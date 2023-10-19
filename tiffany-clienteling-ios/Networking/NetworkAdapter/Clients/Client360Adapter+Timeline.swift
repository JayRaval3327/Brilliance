// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import MaisonKit

// Supported types are
// - Transaction
// - Interaction
// - Newsletter
extension TimelineItemDisplayable {
    init?(item: ClientTimelineV3.ClientTimelineV3Timeline, clientID: String) {
        switch item {
        case .standardInteraction(let interaction):
            self = .buildInteractionItem(interaction: interaction)
        case .manualDateInteraction(let manualInteraction):
            self = .buildManualDateEvent(event: manualInteraction)
        case .manualDateTimeInteraction(let manualInteraction):
            self = .buildManualDateTimeEvent(event: manualInteraction)
        case .timelineNewsletterEntry(let newsletter):
            self = Self.buildNewsletterItem(from: newsletter)
        case .timelineTransactionEntry(let transaction):
            self = .inStoreTransactionItem(id: transaction.id + "@\(UUID().uuidString)",
                                           date: transaction.datetime.value,
                                           totalAmount: CurrencyConvertable(fractionalUnitAmount: transaction.price.value,
                                                                            numberOfFractionalUnitsInMonetaryUnit: transaction.price.divisor,
                                                                            currencyCode: transaction.price.currency),
                                           advisorName: transaction.advisorName ?? "",
                                           storeName: transaction.storeName.isEmpty ? nil : transaction.storeName,
                                           productImages: [])
        case .timelineAppointmentEntry(let appointment):
            self = .buildAppointmentItem(appointment: appointment)
        case .timelineBirthday(let birthday):
            self = .importantDateItem(id: birthday.id,
                                      date: birthday.date.value,
                                      eventName: MKLocalizedString(birthday.subject, comment: ""))
        case .timelineOpportunityEntry(let opportunity):
            self = .opportunityItem(opportunity: opportunity, clientID: clientID)
        default:
            return nil
        }
    }
    
    private static func buildInteractionItem(interaction: StandardInteraction) -> Self {
        switch interaction.metadata {
        case .interactionOutreachMetadata(let outreachMetadata):
            return .outreachItem(id: interaction.id,
                                 date: interaction.datetime.value,
                                 channelName: interaction.channel.rawValue,
                                 advisorName: interaction.advisorName,
                                 storeName: interaction.advisorStore.name,
                                 templateTitle: outreachMetadata.templateName,
                                 requireConfirmation: interaction.shouldValidate)
        case .interactionPayByLinkMetadata(let payByLinkMetadata):
            return .payByLinkItem(id: interaction.id,
                                  date: interaction.datetime.value,
                                  totalAmount: CurrencyConvertable(fractionalUnitAmount: payByLinkMetadata.price.value,
                                                                   numberOfFractionalUnitsInMonetaryUnit: payByLinkMetadata.price.divisor,
                                                                   currencyCode: payByLinkMetadata.price.currency),
                                  numberOfItems: payByLinkMetadata.products.count,
                                  advisorName: interaction.advisorName,
                                  status: MaisonKit.TransactionStatus(orderStatus: payByLinkMetadata.orderStatus),
                                  storeName: interaction.advisorStore.name,
                                  productImages: payByLinkMetadata.products.flatMap(\.productImageURLs).map { .url($0) },
                                  requireConfirmation: interaction.shouldValidate)
        case .interactionProductCuratorMetadata(let metadata):
            return Self.buildCuratorInteraction(interaction, metadata: metadata)
        case .interactionProductShareMetadata(let productShareMetadata):
            return .productShareItem(id: interaction.id,
                                     date: interaction.datetime.value,
                                     channel: interaction.channel.rawValue,
                                     productName: productShareMetadata.product.productName,
                                     advisorName: interaction.advisorName,
                                     storeName: interaction.advisorStore.name,
                                     productImages: productShareMetadata.product.productImageURLs.map { .url($0) },
                                     requireConfirmation: interaction.shouldValidate)
        case .interactionConsultationMetadata(let virtualConsultationMetadata):
            return .consultationItem(id: interaction.id,
                                     date: interaction.datetime.value,
                                     consultationType: .virtual,
                                     timeRange: TimeRange(startTime: virtualConsultationMetadata.startTime.value,
                                                          endTime: virtualConsultationMetadata.endTime.value),
                                     advisorName: interaction.advisorName,
                                     storeName: interaction.advisorStore.name)
        }
    }
    
    private static func buildManualItemAttributes(note: String?) -> [TypedField] {
        if let note, !note.isEmpty {
            return [TypedField(value: .text(lines: [note]), icon: "icon-template")]
        } else {
            return []
        }
    }
    
    private static func buildManualDateEvent(event: ManualDateInteraction) -> Self {
        switch event.metadata {
        case .interactionPostalMetadata(let metadata):
            return .outreachEventItem(
                id: event.id,
                date: event.date.value,
                showTime: false,
                eventType: TimelineClientEventType(id: TimelineEventType.postal.rawValue,
                                                   title: MKLocalizedString(event.titleTranslationKey, comment: "The event title")),
                attributes: Self.buildManualItemAttributes(note: metadata.note),
                advisorName: event.advisorName)
        }
    }
    
    private static func buildManualDateTimeEvent(event: ManualDateTimeInteraction) -> Self {
        switch event.metadata {
        case .interactionClientContactMetadata(let metadata):
            return .outreachEventItem(
                id: event.id,
                date: event.datetime.value,
                showTime: true,
                eventType: TimelineClientEventType(id: TimelineEventType.clientContact.rawValue,
                                                   title: MKLocalizedString(event.titleTranslationKey, comment: "The event title")),
                attributes: Self.buildManualItemAttributes(note: metadata.note),
                advisorName: event.advisorName)
        case .interactionStoreVisitMetadata(let metadata):
            return .consultationEventItem(
                id: event.id,
                date: event.datetime.value,
                showTime: true,
                eventType: TimelineClientEventType(id: TimelineEventType.storeVisit.rawValue,
                                                   title: MKLocalizedString(event.titleTranslationKey, comment: "The event title")),
                attributes: Self.buildManualItemAttributes(note: metadata.note),
                advisorName: event.advisorName)
        case .interactionVisitPickUpMetadata(let metadata):
            return .transactionEventItem(
                id: event.id,
                date: event.datetime.value,
                showTime: true,
                eventType: TimelineClientEventType(id: TimelineEventType.storePickup.rawValue,
                                                   title: MKLocalizedString(event.titleTranslationKey, comment: "The event title")),
                attributes: Self.buildManualItemAttributes(note: metadata.note),
                advisorName: event.advisorName)
        }
    }
    
    private static func buildCuratorInteraction(_ interaction: StandardInteraction,
                                                metadata: InteractionProductCuratorMetadata) -> Self {
        let assets = metadata.products
            .flatMap { $0.productAssetURLs }
            .compactMap { asset -> MediaType? in
                if asset.contentType.starts(with: "image") {
                    return MediaType.image(source: .url(asset.url))
                }
                if asset.contentType.starts(with: "video") {
                    return MediaType.video(source: .url(asset.url), preview: nil)
                }
                return nil
            }
        return .curationTimelineItem(id: interaction.id,
                                     date: interaction.datetime.value,
                                     channel: interaction.channel.rawValue,
                                     advisorName: interaction.advisorName,
                                     storeName: interaction.advisorStore.name,
                                     curationAssets: assets,
                                     requireConfirmation: interaction.shouldValidate)
    }
    
    private static func buildAppointmentItem(appointment: TimelineAppointmentEntry) -> Self {
        switch appointment.channel {
        case .call, .video, .virtualAppointment:
            return .consultationItem(id: appointment.id,
                                     filterId: .consultation,
                                     date: appointment.startTime.value,
                                     consultationType: .virtual,
                                     timeRange: TimeRange(startTime: appointment.startTime.value,
                                                          endTime: appointment.endTime.value),
                                     advisorName: appointment.advisor.name,
                                     storeName: appointment.store?.name)
        case .people, .inStoreAppointment, .none:
            return .consultationItem(id: appointment.id,
                                     filterId: .consultation,
                                     date: appointment.startTime.value,
                                     consultationType: .inStore,
                                     timeRange: TimeRange(startTime: appointment.startTime.value,
                                                          endTime: appointment.endTime.value),
                                     advisorName: appointment.advisor.name,
                                     storeName: appointment.store?.name)
        }
    }
    
    /// Create a `Detail` for `Newsletter` types
    private static func buildNewsletterItem(from item: TimelineNewsletterEntry) -> Self {
        return .newsletterItem(id: item.id,
                               date: item.datetime.value,
                               subject: item.subject)
    }
    
    private static func opportunityItem(opportunity: TimelineOpportunityEntry, clientID: String) -> TimelineItemDisplayable {
        let opportunityAction = ActionType.sceneProvider(sceneFactory: { handler in
            let scene = OpportunityDetailsScene(clientId: clientID, opportunityId: opportunity.id) { _, controller in
                handler.onDone?(controller)
            }
            return AnyScene(scene: scene)
        }, preferredPresentationStyle: .push)
        
        let amount = CurrencyConvertable(fractionalUnitAmount: opportunity.amount?.value ?? 0,
                                        numberOfFractionalUnitsInMonetaryUnit: opportunity.amount?.divisor ?? 0,
                                        currencyCode: opportunity.amount?.currency ?? "USD")
        
        let products: [MediaType] = (opportunity.skuImages ?? []).compactMap { imageUrlString in
            return URL(string: imageUrlString).map { .image(source: .url($0)) }
        }
        
        return TimelineItemDisplayable(id: opportunity.id,
                                       filterId: .opportunity,
                                       date: opportunity.closeDate.value,
                                       title: "\(Labels.opportunityItemTitle): \(opportunity.title)",
                                       footer: opportunity.client?.name,
                                       tag: opportunity.stageName,
                                       tagVariant: "highlighted",
                                       mediaItems: products,
                                       detail: Detail(attributes: [
                                        TypedField(value: .text(lines: [opportunity.opportunityType ?? ""])),
                                        TypedField(value: .currency(amount))
                                       ]),
                                       action: opportunityAction)
    }
    
    enum Labels {
        static let opportunityItemTitle = MKLocalizedString("client360.timeline.opportunity-item", comment: "Prefix for the opportunity item's title in timeline")
    }
}

extension TimelineFilterID {
    /// A convenience timeline filter ID for opportunity items
    static let opportunity = TimelineFilterID(value: "opportunity")
}

extension TimelineDisplayable.Filter {
    /// A convenience filter for the opportunity category
    static let opportunity = Self(id: .opportunity,
                                  name: MKLocalizedString("client360.timeline.filters.opportunity.title",
                                                          comment: "Title for the opportunity filter type"))
}
