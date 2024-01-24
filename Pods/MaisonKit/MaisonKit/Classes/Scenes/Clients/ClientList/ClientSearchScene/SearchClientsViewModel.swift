// Copyright © 2020 LVMH. All rights reserved.

import Foundation
import Combine
import Biodag

// Subclasses don't publish updates if their parent class is `ObservableObject`, it has to be the actual
// subclass. https://stackoverflow.com/questions/57615920/published-property-wrapper-not-working-on-subclass-of-observableobject
public final class SearchClientsViewModel: BaseSearchClientsViewModel, ObservableObject {

    @Published var selectedClients: Set<String>
    @Published var isEditing: Bool = false

    let showCreateClientButton: Bool
    private let onDone: ((Set<String>) -> Void)?

    var shouldShowDoneButton: Bool {
        return self.onDone != nil
    }

    private let router: SearchClientsRouter

    public init(clientListId: String? = nil,
                title: String? = nil,
                selectedClients: Set<String> = [],
                isEditing: Bool = false,
                showCreateClientButton: Bool,
                router: SearchClientsRouter,
                onDismiss: (() -> Void)?,
                onDone: ((Set<String>) -> Void)? = nil) {
        self.router = router
        self.isEditing = isEditing
        self.selectedClients = selectedClients
        self.showCreateClientButton = showCreateClientButton
        self.onDone = onDone
        super.init(clientListId: clientListId,
                   title: title,
                   onDismiss: onDismiss)
    }

    func didTapDone() {
        self.onDone?(self.selectedClients)
    }

    func didSelectClientRow(_ clientRow: ClientSearchRowDisplayable) {
        self.addLastSearchToRecentSearches()
        if !self.isEditing {
            self.router.presentClientDetails(clientId: clientRow.cellProvider.clientID)
        }
    }

    func didTapCreateClient() {
        if Features.manager.isEnabled(.dcmOptions) {
            self.router.presentDCMOptionsSelection { [weak self] formParameters in
                self?.router.presentCreateClient(formParameters: formParameters)
            }
        } else {
            self.router.presentCreateClient(formParameters: nil)
        }
    }
}

extension SearchClientsViewModel: ActionHandlerViewModel {
    var actionHandlingRouter: ActionScenePresenterRouter { return self.router }
}
