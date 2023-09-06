//  Copyright © 2023 LVMH. All rights reserved.

import Combine
import Biodag

struct EditClientThankYouData {
    let welcomeTitle: String
    let welcomeSubtitle: String
    let instructions: [DefaultInstructionItemDisplayable]
}

final class EditClientThankYouViewModel: ObservableObject {

    @Published var thankYouData: ResultState<EditClientThankYouData, ErrorDisplayable> = .waiting

    @Inject private var adapter: Client360Adapter
    private var detailsCall: AnyCancellable?

    private let clientID: String
    private let welcomeTitle: String
    private let welcomeSubtitle: String
    private let instructionTitle: String
    let onDismiss: () -> Void

    init(clientID: String,
         welcomeTitle: String,
         welcomeSubtitle: String,
         instructionTitle: String,
         onDismiss: @escaping () -> Void) {
        self.clientID = clientID
        self.welcomeTitle = welcomeTitle
        self.welcomeSubtitle = welcomeSubtitle
        self.instructionTitle = instructionTitle
        self.onDismiss = onDismiss
    }

    func fetchClientDetails() {
        self.thankYouData = .loading(nil)
        self.detailsCall = self.adapter.getClientHeader(clientId: self.clientID)
            .sink(receiveCompletion: { [weak self] completion in
                switch completion {
                case .finished:
                    break
                case .failure(let error):
                    self?.thankYouData = .failed(ErrorDisplayable(error))
                }
            }, receiveValue: { [weak self] result in
                guard let self else { return }
                switch result {
                case .success(let success):
                    let instructionsTitle = String(format: self.instructionTitle, MaisonKitUser.currentLoggedInUser?.name ?? "N/A")
                    let data = EditClientThankYouData(welcomeTitle: String(format: self.welcomeTitle, success.clientName),
                                                      welcomeSubtitle: String(format: self.welcomeSubtitle, success.clientName),
                                                      instructions: [DefaultInstructionItemDisplayable(icon: "icon-lrg-return-device",
                                                                                                       title: instructionsTitle)])
                    self.thankYouData = .found(data)
                case .failure(let failure):
                    self.thankYouData = .failed(failure)
                }
            })
    }
}
