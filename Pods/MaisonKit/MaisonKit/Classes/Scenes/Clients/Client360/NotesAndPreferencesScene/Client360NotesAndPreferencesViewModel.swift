// Copyright © 2020 LVMH. All rights reserved.

import Foundation
import SwiftUI
import Combine
import Biodag

/// A view model to handle the notes and preferences from the `Client360NotesAndPreferencesView`.
final class Client360NotesAndPreferencesViewModel: GenericForm.ViewModel<AnyFormData> {

    // swiftlint:disable line_length
    private enum Labels {
        static let notesHeader =  MKLocalizedString("client360.notesAndPreferences.notes.title",
                                                    comment: "The title for the form section header for 'Notes'")
        static let preferencesHeader = MKLocalizedString("client360.notesAndPreferences.preferences.title",
                                                         comment: "The title for the form section header for 'Preferences'")
        static let notesTitleFormat = MKLocalizedString("client360.notesAndPreferences.notes.default-title-format.title",
                                                        comment: "The format for the title in each note. The first placeholder is the client advisor's name, the second is the store name and the third one is the date the note was recorded.")
    }
    // swiftlint:enable line_length

    private let clientID: String

    @Inject private var client360Adapter: Client360Adapter
    private var cancellables = Set<AnyCancellable>()

    init(clientID: String, router: GenericFormRouter) {
        self.clientID = clientID
        super.init(data: CurrentValueSubject(AnyFormData(data: [:])),
                   isReadOnly: true,
                   router: router)
    }

    func fetchNotesAndPreferences() {
        self.page = .loading(nil)
        // Fallback in case the new adapter method hasn't been implemented
        // TODO: Remove when we make these methods unavailable
        let fallback = Publishers.Zip(self.client360Adapter.getNotes(clientId: self.clientID),
                                      self.client360Adapter.getPreferences(clientId: self.clientID))
            .map { notes, preferences in
                let notesFields = notes.value?.items.map { noteItem in
                    let title = String(format: Labels.notesTitleFormat,
                                       noteItem.advisorNameField.value.toString(),
                                       noteItem.storeNameField.value.toString(),
                                       noteItem.dateField.toString())
                    return TypedField(id: noteItem.id,
                                      title: title,
                                      value: .text(lines: [noteItem.content]),
                                      isCopyable: false,
                                      icon: nil)
                }

                let notesSection = notesFields.map { notes in
                    FormTypedFieldSection(title: Labels.notesHeader, fields: notes)
                }

                let preferencesSection = preferences.value.map {
                    FormTypedFieldSection(title: Labels.preferencesHeader, fields: $0.items)
                }

                let details = Client360Displayable.Details(items: [preferencesSection, notesSection].compactMap { $0 })
                return Result<Client360Displayable.Details, ErrorDisplayable>.success(details)
            }

        // First try to fetch the new adapter method
        self.client360Adapter.getPreferences(clientID: self.clientID)
            // If that didn't work, fetch the deprecated methods
            .patchUnimplemented(to: fallback)
            .catch { Just(.failure(ErrorDisplayable($0))) }
            .sink(receiveValue: { [weak self] result in
                guard let self else { return }
                switch result {
                case .success(let displayable):
                    self.page = .found(displayable.page)
                    self.data.send(displayable.data)
                case .failure(let error):
                    self.page = .failed(error)
                }
            })
            .store(in: &self.cancellables)
    }

    func logViewAnalytics() {
        Analytics.log(NotesAndPreferencesViewedEvent())
    }
}
