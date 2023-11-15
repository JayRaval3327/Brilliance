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
        let standartInteraction = CreateStandardInteraction(interaction: interaction)
        return self.networking.interactionsControllerCreateV3(body: .createStandardInteraction(standartInteraction))
            .unwrapDefaultSuccessResponse()
            .handleEvents(receiveOutput: { [weak self] _ in
                self?.updateClientTimeline(for: standartInteraction.clientId)
                self?.updateClientHeader(for: standartInteraction.clientId)
            })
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
    init(interaction: OutreachInteractionCreation) {
        let channel = StandardInteractionChannel(interaction.channel)
        self.init(channel: channel,
                  clientId: interaction.realClientID,
                  datetime: ISO8601DateTime(value: interaction.date),
                  metadata: .interactionOutreachCreationMetadata(InteractionOutreachCreationMetadata(context: .outreachTemplate, 
                                                                                                     templateId: interaction.realTemplateID)),
                  reason: interaction.reason,
                  type: .standardInteraction)
    }
}

extension StandardInteractionChannel {
    init(_ from: OutreachType) {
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

extension OutreachInteractionCreation {
    /// ID of the template used for the outreach
    var realTemplateID: String? {
        return self.templateId?.components(separatedBy: "#").first
    }

    /// The reason associated to the outreach
    var reason: String? {
        if self.templateId?.contains("#") == true {
            return self.templateId?.components(separatedBy: "#").last
        }
        if self.clientId.contains("#") {
            return self.clientId.components(separatedBy: "#").last
        }
        return nil
    }

    /// ID of the client associated to the outreach
    var realClientID: String {
        return self.clientId.components(separatedBy: "#").first ?? self.clientId
    }
}
