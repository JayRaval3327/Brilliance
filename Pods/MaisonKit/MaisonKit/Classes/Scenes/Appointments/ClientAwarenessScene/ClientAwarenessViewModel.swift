// Copyright © 2023 LVMH. All rights reserved.

import Combine
import Biodag
import MaisonKitUI

final class ClientAwarenessViewModel: ObservableObject {

    private enum Labels {
        // swiftlint:disable line_length
        static let navigationTitle = MKLocalizedString("client-awareness.view-model.navigation.title",
                                                              comment: "A title present in the navigation bar of the client awareness screen which give the ability to contact a client when a change is made to their bookings to inform them")
        // swiftlint:enable line_length
    }

    @Inject private var appointmentsAdapter: AppointmentsAdapter
    private let router: ClientAwarenessRouter
    private let outreachHandler = OutreachPublisherHandler()
    private var outreachCacheResult: Result<OutreachSelectionDisplayable, ErrorDisplayable>?
    let clientID: String
    let title: String = Labels.navigationTitle
    @Published private (set) var outreachChannels: ResultState<OutreachSelectionDisplayable, ErrorDisplayable> = .waiting
    @Published private (set) var selectedButtonState: SelectedButton = .dontNotifyButton
    @Published private (set) var notifyButtonVariant: ButtonActionRowVariant?
    @Published private (set) var dontNotifyButtonVariant: ButtonActionRowVariant?
    @Published private(set) var isLoading = false

    enum SelectedButton {
        case notifyButton
        case dontNotifyButton
    }

    private let onDone: () -> Void
    private(set) var cancellables: Set<AnyCancellable> = []

    init(clientID: String,
         onDone: @escaping (() -> Void),
         router: ClientAwarenessRouter) {
        self.clientID = clientID
        self.onDone = onDone
        self.router = router
    }

    func fetchOutreachChannels() {
        self.outreachChannels = .loading(nil)
        self.appointmentsAdapter.getAppointmentClientOutreachChannels(clientID: self.clientID)
            .handleEvents(receiveOutput: { res in
                self.outreachCacheResult = res
            })
            .sink { [weak self] completion in
                switch completion {
                case .failure(let failure):
                    // TODO: show error
                    self?.outreachChannels = .failed(ErrorDisplayable(failure))
                case .finished:
                    break
                }
            } receiveValue: { [weak self] outreach in
                self?.updateButtonsVariant(with: outreach.value)
                self?.outreachChannels = ResultState.fromResult(result: outreach)
            }
            .store(in: &self.cancellables)
    }

    func didTapNext() {
        if self.selectedButtonState == .notifyButton {
            self.goToOutreachScene()
        } else {
            self.onDone()
        }
    }

    func didTapOn(_ button: SelectedButton, with outreach: OutreachSelectionDisplayable?) {
        switch button {
        case .notifyButton:
            if let outreach, self.clientHasOutreachChannel(in: outreach) {
                self.selectedButtonState = .notifyButton
            }
        case .dontNotifyButton:
            self.selectedButtonState = .dontNotifyButton
        }
        self.updateButtonsVariant(with: outreach)
    }

    private func updateButtonsVariant(with outreach: OutreachSelectionDisplayable?) {
        guard let outreach, self.clientHasOutreachChannel(in: outreach) else {
            self.dontNotifyButtonVariant = .highlighted
            self.notifyButtonVariant = .disabled
            return
        }

        if self.selectedButtonState == .notifyButton {
            self.notifyButtonVariant = .highlighted
            self.dontNotifyButtonVariant = nil
        } else {
            self.dontNotifyButtonVariant = .highlighted
            self.notifyButtonVariant = nil
        }
    }

    private func clientHasOutreachChannel(in outreach: OutreachSelectionDisplayable?) -> Bool {
        guard let outreach else {
            return false
        }

        return self.getEntryTypeAllowedIn(outreach).isEmpty == false
    }

    func shouldShowBanner(for outreach: OutreachSelectionDisplayable?) -> Bool {
        guard let outreach else {
            return false
        }

        return self.getEntryTypeAllowedIn(outreach).isEmpty
    }

    private func getEntryTypeAllowedIn(_ outreachSelection: OutreachSelectionDisplayable?) -> [OutreachType] {
        guard let outreachSelection else {
            return []
        }

        return outreachSelection.entries.compactMap {
            switch $0 {
            case .item(let outreachSelectionEntryItem):
                switch outreachSelectionEntryItem.entryType {
                case .outreach(let type, _):
                    return type
                case .action:
                    return nil
                }
            case .expandableItem(let expandable):
                for item in expandable.children {
                    switch item.entryType {
                    case .outreach(let type, _):
                        return type
                    case .action:
                        return nil
                    }
                }
            }
            return nil
        }
    }

    private func goToOutreachScene() {
        self.router.presentOutreachScene(getOutreachActions: { [appointmentsAdapter, clientID] in
            appointmentsAdapter.getAppointmentClientOutreachChannels(clientID: clientID)
        }, onItemSelected: { [weak self] type, recipient in
            guard let self else { return }
            self.router.presentTemplateSelection(
                outreachFlowItem: OutreachFlowItem(clientID: self.clientID,
                                                   type: type,
                                                   recipient: recipient),
                getTemplates: {
                    self.appointmentsAdapter.getAppointmentTemplates(clientID: self.clientID)
                },
                onDone: { result in
                    self.handleOutreachResult(result)
                })
        })
    }

    private func handleOutreachResult(_ result: OutreachResult) {
        switch result.resultStatus {
        case .success:
            // Create an Outreach Interaction Object to send to the server
            let interaction = OutreachInteractionCreation(result: result)
            // Call server to create The Interaction
            let publisher = self.appointmentsAdapter.createAppointmentInteraction(interaction: interaction)
            self.outreachHandler.sinkPublisherWhenNeeded(publisher, onDone: nil)
            Analytics.log(OutreachActionPerformedEvent(type: result.outreachType,
                                                       templateUsed: result.templateName))
            self.onDone()
        case .failure:
            // Log analytics?
            break
        case .cancelled:
            // Do nothing
            break
        }
    }
}
