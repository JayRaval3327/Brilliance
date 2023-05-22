// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import Biodag
import Combine
import MaisonKit

private class OutreachActionViewModel {
    static let `default` = OutreachActionViewModel()

    @Inject private var outreachAdapter: OutreachAdapter

    func getOutreachActions(clientId: String) -> AnyPublisher<Result<OutreachSelectionDisplayable, ErrorDisplayable>, Error> {
        return self.outreachAdapter.getClientOutreachChannels(clientID: clientId)
    }

    func getTemplates(clientId: String) -> AnyPublisher<Result<TemplatesDisplayable, ErrorDisplayable>, Error> {
        return self.outreachAdapter.getTemplates(clientId: clientId)
    }

    func createInteraction(interaction: OutreachInteractionCreation) -> VoidResultPublisher {
        return self.outreachAdapter.createInteraction(interaction: interaction)
    }
}
