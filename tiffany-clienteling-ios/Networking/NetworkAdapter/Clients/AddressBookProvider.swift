//
//  AddressBookProvider.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 04/07/2023.
//

import Foundation
import Combine
import MaisonKit
import Biodag

protocol ClientAddressBookAdapter {
    func addToAddressBook(clientID: String) -> AnyPublisher<Void, ErrorDisplayable>
}

final class ClientAddressBookProvider {
    
    @Inject private var adapter: ClientAddressBookAdapter

    private init () {}
    
    static let shared = ClientAddressBookProvider()

    private enum Labels {
        static let addToBookSuccessText = MKLocalizedString("clients.actions.addToAdressBook.success.title",
                                                            comment: "a toast message to show when adding to address book is successfull")
        static let addToAddressBookActionTitle = MKLocalizedString("clients.actions.addToAdressBook.title",
                                                                   comment: "The title of adding to address book action")
        static let addToBookErrorText = MKLocalizedString("clients.actions.addToAdressBook.error.title",
                                                          comment: "an error toast message to show when adding to address book failed")
        static let addToBookConfirmationTitle = MKLocalizedString("clients.actions.addToAdressBook.alert.title",
                                                                  comment: "the alert title to show when adding to address book")
        static let addToBookConfirmationMessage = MKLocalizedString("clients.actions.addToAdressBook.alert.message",
                                                                  comment: "the alert message to show when adding to address book")
        static let addToBookConfirmationLeftButton = MKLocalizedString("clients.actions.addToAdressBook.alert.left-button.message",
                                                                  comment: "the alert left button to show when adding to address book")
        static let addToBookConfirmationRightButton = MKLocalizedString("clients.actions.addToAdressBook.alert.right-button.message",
                                                                  comment: "the alert right button to show when adding to address book")
    }
    
    private var cancellables = Set<AnyCancellable>()
    
    private func addToAdressBook(clientID: String) {
        self.adapter.addToAddressBook(clientID: clientID)
            .sink { completion in
                if case .failure = completion {
                    ToastView.show(text: Labels.addToBookErrorText, style: .error)
                }
            } receiveValue: { _ in
                ToastView.show(text: Labels.addToBookSuccessText, style: .success)
            }
            .store(in: &self.cancellables)
    }
    
    func getAction(clientID: String) -> MenuAction {
        return MenuAction(localizedTitle: Labels.addToAddressBookActionTitle, imageIdentifier: "icon-add-client") {
            AlertPresenter.show(title: Labels.addToBookConfirmationTitle,
                                message: Labels.addToBookConfirmationMessage,
                                actions: [
                                    .cancel(title: Labels.addToBookConfirmationLeftButton),
                                    AlertAction(title: Labels.addToBookConfirmationRightButton, action: { [weak self] in
                                        self?.addToAdressBook(clientID: clientID)
                                    })
                                ])
        }
    }
    
}

extension MenuAction {
    static func addToAddressBook(clientID: String) -> MenuAction {
        return ClientAddressBookProvider.shared.getAction(clientID: clientID)
    }
}
