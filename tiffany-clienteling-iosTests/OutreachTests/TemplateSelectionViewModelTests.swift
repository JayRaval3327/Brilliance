//
//  TemplateSelectionViewModel.swift
//  tiffany-clienteling-iosTests
//
//  Created by Bernard on 23.11.23.
//

import XCTest
import MaisonKit
import Combine
import Biodag
@testable import tiffany_clienteling_ios

final class StubTemplateSelectionAdapter: TemplateSelectionAdapter {
    func getReasons() -> AnyPublisher<Result<ReasonSelectionData, ErrorDisplayable>, Error> {
        return self._getReasons()
    }
    var _getReasons: () -> AnyPublisher<Result<ReasonSelectionData, ErrorDisplayable>, Error> = { fatalError("Unimplemented") }
}

final class StubOutreachAdapter: OutreachAdapter {
    
    var _getTemplates: (String) -> AnyPublisher<Result<TemplatesDisplayable, ErrorDisplayable>, Error> = { _ in fatalError("Unimplemented") }
    var _getOutreachChannels: (String) -> AnyPublisher<Result<OutreachSelectionDisplayable, ErrorDisplayable>, Error> = { _ in fatalError("Unimplemented") }
    
    func getClientOutreachChannels(clientID: String) -> AnyPublisher<Result<MaisonKit.OutreachSelectionDisplayable, MaisonKit.ErrorDisplayable>, Error> {
        return self._getOutreachChannels(clientID)
    }
    
    func getTemplates(clientId: String) -> AnyPublisher<Result<MaisonKit.TemplatesDisplayable, MaisonKit.ErrorDisplayable>, Error> {
        return self._getTemplates(clientId)
    }
    
    func createInteraction(interaction: MaisonKit.OutreachInteractionCreation) -> MaisonKit.VoidResultPublisher {
        fatalError("Unimplemented")
    }
}

private let englishTemplateLanguage = TemplateLanguage(code: "en", name: "English")

final class TemplateSelectionViewModelTests: XCTestCase {
    
    var outreachAdapter: StubOutreachAdapter!
    var templateSelectionAdapter: StubTemplateSelectionAdapter!
    private var cancellables = Set<AnyCancellable>()

    override func setUpWithError() throws {
        self.templateSelectionAdapter = StubTemplateSelectionAdapter()
        self.outreachAdapter = StubOutreachAdapter()
        let dependencies = DependencyResolver {
            Module { self.templateSelectionAdapter as TemplateSelectionAdapter }
            Module { self.outreachAdapter as OutreachAdapter}
        }
        dependencies.build()
    }

    override func tearDownWithError() throws {
        self.templateSelectionAdapter = nil
        self.outreachAdapter = nil
    }
    
    func testTemplateSelection_filtersAvailableTemplatesByOutreachEmailType() {
        let flowItem = OutreachFlowItem(clientID: "0015J0000099qW1QAI", type: .email, recipient: "hello@example.com")
        self.setMockTemplatesResult(.success(self.buildMockTemplateData()))
        self.setMockReasonsResult(.success(self.buildMockReasonsSelectionItems()))
        let viewModel = TemplateSelectionViewModel(outreachFlowItem: flowItem,
                                                   assetURLs: [],
                                                   getTemplates: {
                                                    return self.outreachAdapter.getTemplates(clientId: flowItem.clientID)
                                                   },
                                                   onDone: { _, _ in },
                                                   router: TestTemplateSelectionRouter())
        
        viewModel.fetchReasonTemplatesAndLanguages()
        viewModel.$templateData.sink { newData in
            XCTAssertEqual(newData.value?.availableLanguages.first?.code, TemplateLanguage.allLanguages.code)
            XCTAssertEqual(newData.value?.availableTemplates.first?.skipsFiltering, true)
            XCTAssertEqual(newData.value?.availableTemplates.count, 4) // 5 templates (html) from server + blank template
            XCTAssertEqual(newData.value?.selectedLanguage.code, englishTemplateLanguage.code)
        }.store(in: &cancellables)
    }
    
    func testTemplateSelection_filtersAvailableTemplatesByOutreachSmsType() {
        let flowItem = OutreachFlowItem(clientID: "0015J0000099qW1QAI", type: .sms, recipient: "hello@example.com")
        self.setMockTemplatesResult(.success(self.buildMockTemplateData()))
        self.setMockReasonsResult(.success(self.buildMockReasonsSelectionItems()))
        let viewModel = TemplateSelectionViewModel(outreachFlowItem: flowItem,
                                                   assetURLs: [],
                                                   getTemplates: {
                                                    return self.outreachAdapter.getTemplates(clientId: flowItem.clientID)
                                                   },
                                                   onDone: { _, _ in },
                                                   router: TestTemplateSelectionRouter())
        
        viewModel.fetchReasonTemplatesAndLanguages()
        viewModel.$templateData.sink { newData in
            XCTAssertEqual(newData.value?.availableLanguages.first?.code, TemplateLanguage.allLanguages.code)
            XCTAssertEqual(newData.value?.availableTemplates.first?.skipsFiltering, true)
            XCTAssertEqual(newData.value?.availableTemplates.count, 2) // 1 templates (text) from server + blank template
            XCTAssertEqual(newData.value?.selectedLanguage.code, englishTemplateLanguage.code)
        }.store(in: &cancellables)
    }
    
    func testTemplateSelection_whenUpdatingSelectedLanguage_filtersAvailableTemplates() {
        let flowItem = OutreachFlowItem(clientID: "0015J0000099qW1QAI", type: .email, recipient: "hello@example.com")
        self.setMockTemplatesResult(.success(self.buildMockTemplateData()))
        self.setMockReasonsResult(.success(self.buildMockReasonsSelectionItems()))
        let viewModel = TemplateSelectionViewModel(outreachFlowItem: flowItem,
                                                   assetURLs: [],
                                                   getTemplates: {
                                                    return self.outreachAdapter.getTemplates(clientId: flowItem.clientID)
                                                   },
                                                   onDone: { _, _ in },
                                                   router: TestTemplateSelectionRouter())
        
        viewModel.fetchReasonTemplatesAndLanguages()
        let callExpectation = self.expectation(description: "Calls the available templates")
        var numberOfCalls = 0
        
        viewModel.$templateData.sink { newData in
            
            XCTAssertEqual(newData.value?.availableLanguages.first?.code, TemplateLanguage.allLanguages.code)
            XCTAssertEqual(newData.value?.availableTemplates.first?.skipsFiltering, true)
            
            if numberOfCalls == 0 {
                XCTAssertEqual(newData.value?.availableTemplates.count, 4) // 5 templates (html) from server + blank template
                XCTAssertEqual(newData.value?.selectedLanguage.code, englishTemplateLanguage.code)
            } else if numberOfCalls == 1 {
                XCTAssertEqual(newData.value?.availableTemplates.count, 1) // 0 french templates (html) + blank template
                XCTAssertEqual(newData.value?.selectedLanguage.code, "fr")
                callExpectation.fulfill()
            } else {
                XCTFail("Should only be called twice")
            }
            numberOfCalls += 1
        }.store(in: &cancellables)
        
        viewModel.selectedLanguageId = "fr"
        
        self.waitForExpectations(timeout: 1, handler: nil)
    }
    
    private func setMockTemplatesResult(_ result: Result<TemplatesDisplayable, ErrorDisplayable>) {
        self.outreachAdapter._getTemplates = { _ in
            return Future { $0(.success(result)) }.eraseToAnyPublisher()
        }
    }
    
    private func setMockReasonsResult(_ result: Result<ReasonSelectionData, ErrorDisplayable>) {
        self.templateSelectionAdapter._getReasons = {
            return Future { $0(.success(result))}.eraseToAnyPublisher()
        }
    }
    
    private func buildMockTemplateData() -> TemplatesDisplayable {
        let templates = [
            .blankTemplate,
            Template(id: "1", name: "Template 1", languageCode: "en", content: "This is the content 1", contentType: .text),
            Template(id: "2", name: "Template 2", languageCode: "fr", content: "This is the content 2", contentType: .text),
            Template(id: "3", name: "Template 3", languageCode: "es", content: "This is the content 3", contentType: .text),
            Template(id: "4", name: "Template 4", languageCode: "fr", content: "This is the content 4", contentType: .text),
            Template(id: "5", name: "Template 5", languageCode: "fr", content: "This is the content 5", contentType: .text),
            Template(id: "6", name: "Template 6", languageCode: "en", content: "This is the html content 6", contentType: .html),
            Template(id: "7", name: "Template 7", languageCode: "es", content: "This is the html content 7", contentType: .html),
            Template(id: "8", name: "Template 8", languageCode: "en", content: "This is the html content 8", contentType: .html),
            Template(id: "9", name: "Template 9", languageCode: "es", content: "This is the html content 9", contentType: .html),
            Template(id: "10", name: "Template 10", languageCode: "en", content: "This is the html content 10", contentType: .html)
        ]
        let languages = [
            .allLanguages,
            TemplateLanguage(code: "en", name: "English"),
            TemplateLanguage(code: "fr", name: "Francaise"),
            TemplateLanguage(code: "es", name: "Español")
        ]
        return TemplatesDisplayable(templates: templates, languages: languages)
    }
    
    private func buildMockReasonsSelectionItems() -> ReasonSelectionData {
        return .init(appLanguage: englishTemplateLanguage.code,
                     reasons: [
                        .init(id: "1", title: "First"),
                        .init(id: "2", title: "Second"),
                        .init(id: "3", title: "Third")
                     ])
    }
}
