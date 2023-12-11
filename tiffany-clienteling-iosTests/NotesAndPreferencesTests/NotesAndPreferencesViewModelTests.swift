//
//  NotesAndPreferencesViewModelTests.swift
//  tiffany-clienteling-iosTests
//
//  Created by Yona Harel on 27/11/2023.
//

import XCTest
@testable import tiffany_clienteling_ios
import Combine
import MaisonKit
import Biodag

final class StubNotesAndPreferencesAdapter: Client360DetailsAdapter {
    func fetchNotesAndPreferences(clientID: String) -> AnyPublisher<Result<NotesAndPreferencesDisplayable, ErrorDisplayable>, Error> {
        return self._fetchNotesAndPreferences(clientID)
    }
    
    func fetchDynamicForm(recordTypeID: String, preferenceID: String?) -> AnyPublisher<Result<AnyFormWizardDisplayable, ErrorDisplayable>, Error> {
        fatalError()
    }
    
    func upsertPrefernce(preferenceID: String?, recordTypeID: String, clientID: String, data: MaisonKit.AnyFormData) -> Future<Void, MaisonKit.ErrorDisplayable> {
        fatalError()
    }
    
    func deletePreference(preferenceID: String, clientID: String) -> Future<Void, MaisonKit.ErrorDisplayable> {
        fatalError()
    }
    
    var _fetchNotesAndPreferences: (String) -> AnyPublisher<Result<NotesAndPreferencesDisplayable, ErrorDisplayable>, Error> = { _ in
        fatalError()
    }
}

final class NotesAndPreferencesViewModelTests: XCTestCase {
    private var cancellables = Set<AnyCancellable>()
    var adapter: StubNotesAndPreferencesAdapter!
    var subject: CurrentValueSubject<Result<NotesAndPreferencesDisplayable, ErrorDisplayable>, Error>!
    
    override func setUpWithError() throws {
        self.adapter = StubNotesAndPreferencesAdapter()
        let dependencies = DependencyResolver {
            Module { self.adapter as Client360DetailsAdapter }
        }
        dependencies.build()
    }

    override func tearDownWithError() throws {
        self.adapter = nil
    }
    
    @MainActor
    func testWhenChangingAPreferenceViewModelUpdates() throws {
        let router = TestNotesAndPreferencesRouter()
        let testRecord = NotesAndPreferencesDisplayable.Record(id: UUID().uuidString, title: "test", isEditable: true, values: ["1"])
        self.subject = .init(.success(self.buildMockData(records: [testRecord])))
        router._presentEditNewEntry = { [unowned self] id, _, _, onDone in
            onDone(true)
            self.subject.send(.success(self.buildMockData(records: [
                .init(id: id, title: testRecord.title, isEditable: testRecord.isEditable, values: ["2"])
            ])))
        }
        self.adapter._fetchNotesAndPreferences = { [unowned self] _ in
            return self.subject.eraseToAnyPublisher()
        }
        let expectation = self.expectation(description: "listen to notes and preferences")
        let viewModel = NotesAndPreferencesViewModel(router: router, clientId: UUID().uuidString)
        var calls = 0
        Task { @MainActor in
            await viewModel.fetchItems()
        }
        viewModel.$notesAndPreferences
            .dropFirst(2)
            .sink { result in
                guard let notesAndPrefs = result.value else {
                    return XCTFail("Should not be `nil`")
                }
                let value = notesAndPrefs.tabs[0].sections[0].records[0].values[0]
                if calls == 0 {
                    XCTAssertEqual(value, "1")
                } else if calls == 1 {
                    XCTAssertEqual(value, "2")
                    expectation.fulfill()
                } else {
                    XCTFail("The sink should be called only twice")
                }
                calls += 1
            }
            .store(in: &self.cancellables)
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            viewModel.didTapEditPreference(recordTypeId: testRecord.id, preferenceId: UUID().uuidString)
        }
        self.wait(for: [expectation], timeout: 3)
    }

    func buildMockData(records: [NotesAndPreferencesDisplayable.Record]) -> NotesAndPreferencesDisplayable {
        return NotesAndPreferencesDisplayable(tabs: [
            NotesAndPreferencesDisplayable.Tab(
                id: UUID().uuidString,
                title: "Some Title",
                sections: [
                    NotesAndPreferencesDisplayable.Section(id: UUID().uuidString,
                                                           title: "",
                                                           subtitle: "",
                                                           records: records,
                                                           isCreatable: false)
                ]
            )
        ])
    }
}
