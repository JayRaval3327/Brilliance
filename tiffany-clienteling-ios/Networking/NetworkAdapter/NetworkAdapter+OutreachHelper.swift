// Copyright © 2021 LVMH. All rights reserved.

import Foundation
import Combine
import MaisonKit
import Moya

extension NetworkAdapter {

    func getOutreachChannels(clientId: String, channelTypes: [OutreachChannels]) -> AnyPublisher<Result<OutreachSelectionDisplayable, ErrorDisplayable>, Error> {
        return self.networking.clientsControllerFindOutreachOne(clientId: clientId, channels: channelTypes)
            .unwrapDefaultSuccessResponse()
            .map(\.data.result.channels)
            .mapToResultViewModel { channels in
                return OutreachSelectionDisplayable(entries: channels.compactMap { OutreachSelectionEntry(channel: $0) })
            }
    }

    func getClientOutreachChannels(clientID: String,
                                   channelTypes: [OutreachChannels],
                                   additionalEntries: [OutreachSelectionEntry] = []) -> AnyPublisher<Result<OutreachSelectionDisplayable, ErrorDisplayable>, Error> {
        return self.networking.clientsControllerFindOutreachOne(clientId: clientID, channels: channelTypes)
            .unwrapDefaultSuccessResponse()
            .map(\.data.result.channels)
            .mapToResultViewModel { channels in
                let givenEntries = channels.compactMap { OutreachSelectionEntry(channel: $0) }
                return OutreachSelectionDisplayable(entries: givenEntries + additionalEntries)
            }
    }

    func createOutreach(interaction: OutreachInteractionCreation) -> VoidResultPublisher {
        guard let standartInteraction = CreateStandardInteraction(interaction: interaction) else {
            return Just(.failure(ErrorDisplayable(localizedDescription: MKLocalizedString("Unsupported interaction type",
                                                                                          comment: "Error to return when the interaction type is not supported"))))
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
        }
        
        return self.networking.interactionsControllerCreateV3(body: .createStandardInteraction(standartInteraction))
            .unwrapDefaultSuccessResponse()
            .onFinished { [weak self] in
                self?.updateClientTimeline(for: interaction.clientId)
                self?.updateClientHeader(for: interaction.clientId)
            }
            .mapToResultViewModel { _ in }
    }
}

extension OutreachSelectionEntry {
    init?(channel: ClientOutreachChannel) {
        switch channel.type {
        case .call:
            guard let recipients = channel.recipients else { return nil }
            self = .call(recipients: recipients, isPreferred: channel.isPreferred)
        case .sms:
            guard let recipients = channel.recipients else { return nil }
            self = .sms(recipients: recipients, isPreferred: channel.isPreferred)
        case .email:
            guard let recipients = channel.recipients else { return nil }
            self = .outlook(recipients: recipients, isPreferred: channel.isPreferred)
        case .whatsApp:
            guard let recipients = channel.recipients else { return nil }
            self = .whatsapp(recipients: recipients, isPreferred: channel.isPreferred)
        case .weChat:
            self = .wechat(isPreferred: channel.isPreferred)
        case .postal:
            return nil
        case .line:
            self = .line(isPreferred: channel.isPreferred)
        case .lineWorks:
            self = .lineWorks(isPreferred: channel.isPreferred)
        case .kakao:
            self = .kakao(isPreferred: channel.isPreferred)
        }
    }
}

/// Context of the interaction, could be from a product share, client outreach or pay by link
enum MKInteractionContext {
    case client360
    case productShare(productId: String)
    case payByLink(orderId: String)
    case curation(curationID: String)
    case consultation
}

extension CreateStandardInteraction {
    init?(interaction: OutreachInteractionCreation) {
        guard let channel = StandardInteractionChannel(interaction.channel),
              let reason = CreateStandardInteraction.extractReason(from: interaction) else {
            return nil
        }
        self.init(channel: channel,
                  clientId: interaction.clientId.components(separatedBy: "#").first ?? interaction.clientId,
                  datetime: ISO8601DateTime(value: interaction.date),
                  metadata: .interactionOutreachCreationMetadata(InteractionOutreachCreationMetadata(context: .outreachTemplate)),
                  reason: reason,
                  type: .standardInteraction)
    }

    private static func extractReason(from interaction: OutreachInteractionCreation) -> String? {
        if interaction.templateId?.contains("#") == true {
            return interaction.templateId?.components(separatedBy: "#").last
        }
        if interaction.clientId.contains("#") {
            return interaction.clientId.components(separatedBy: "#").last
        }
        return nil
    }
}

extension StandardInteractionChannel {
    init?(_ from: OutreachType) {
        switch from {
        // TODO: Fix this when the server has support for facetime
        case .call, .facetime:
            self = .call
        case .sms:
            self = .sms
        case .email, .outlook:
            self = .email
        case .whatsapp:
            self = .whatsApp
        case .wechat:
            self = .weChat
        case .kakao:
            self = .kakao
        case .line:
            self = .line
        case .lineWorks:
            self = .lineWorks
        }
    }
}

extension InteractionContext {
    init(_ from: MKInteractionContext) {
        switch from {
        case .client360:
            self = .outreachTemplate
        case .productShare:
            self = .productShare
        case .payByLink:
            self = .paymentLink
        case .curation:
            self = .productCurator
        case .consultation:
            self = .virtualConsultation
        }
    }
}
