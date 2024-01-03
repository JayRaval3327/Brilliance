//
//  OutreachMessageViewModelTests.swift
//  tiffany-clienteling-iosTests
//
//  Created by Yona Harel on 02/01/2024.
//

import XCTest
@testable import tiffany_clienteling_ios
import CombineExpectations
import MaisonKit

final class TestOutreachMessageFormRouter: tiffany_clienteling_ios.OutreachMessageFormRouter {
    func presentInstructions(instructionsData: MaisonKit.InstructionsData) {
        self._presentInstructions(instructionsData)
    }
    
    func presentSMSComposer(messageData: MaisonKit.MessageData, onDone: @escaping (MaisonKit.CancellableResult) -> Void) {
        self._presentSMSComposer(messageData, onDone)
    }
    
    func presentMailComposer(emailData: MaisonKit.EmailData, onDone: @escaping (MaisonKit.CancellableResult) -> Void) {
        self._presentMailComposer(emailData, onDone)
    }
    
    func presentAssetSelection(onDone: @escaping ([tiffany_clienteling_ios.AssetsItem]) -> Void) {
        self._presentAssetSelection(onDone)
    }
    
    var _presentInstructions: (InstructionsData) -> Void = { _ in }
    var _presentAssetSelection: (@escaping ([tiffany_clienteling_ios.AssetsItem]) -> Void) -> Void = { _ in }
    var _presentSMSComposer: (MaisonKit.MessageData, @escaping (MaisonKit.CancellableResult) -> Void) -> Void = { _, _ in }
    var _presentMailComposer: (EmailData, @escaping (MaisonKit.CancellableResult) -> Void) -> Void = { _, _ in }
}

final class OutreachMessageViewModelTests: XCTestCase {

    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
        if isRunningCI() {
            MaisonKitUser.currentLoggedInUser = User(id: "1",
                                                     email: "1",
                                                     name: "1",
                                                     role: nil,
                                                     store: nil,
                                                     contact: nil,
                                                     displayFields: nil)
        }
    }

    override func tearDownWithError() throws {
        if isRunningCI() {
            // Put teardown code here. This method is called after the invocation of each test method in the class.
            MaisonKitUser.currentLoggedInUser = nil
        }
    }
    
    func testWhenSelectedLanguageAndSelectedReason_withoutAssets_AdapterGetsTheRightValues() {
        let clientID = UUID().uuidString
        let reason = UUID().uuidString
        let templateID = UUID().uuidString
        let router = TestOutreachMessageFormRouter()
        let expectation = expectation(description: "onDone closure of the viewmodel")
        let viewModel = OutreachMessageViewModel(outreachType: .outlook,
                                                 assetURLs: [],
                                                 clientId: clientID,
                                                 languageCode: "en",
                                                 recipient: "recipient",
                                                 template: self.getTemplate(id: templateID),
                                                 reason: reason,
                                                 onDone: { result in
            let createInteraction = OutreachInteractionCreation(result: result)
            XCTAssertEqual(createInteraction.clientId, clientID)
            XCTAssertEqual(createInteraction.reason, reason)
            XCTAssertEqual(createInteraction.realTemplateID, templateID)
            XCTAssertEqual(createInteraction.languageCode, "en")
            expectation.fulfill()
        }, router: router)
        viewModel.didTapSendMessage()
        self.wait(for: [expectation], timeout: 1)
    }

    func testWhenSelectedLanguageAndSelectedReason_withAssets_AdapterGetsTheRightValues() {
        let clientID = UUID().uuidString
        let reason = UUID().uuidString
        let templateID = UUID().uuidString
        let router = TestOutreachMessageFormRouter()
        router._presentAssetSelection = { onDone in
            onDone([
                .init(id: "some ID",
                      asset: .image(source: .url(URL(string: "https://picsum.photos/200")!)))
            ])
        }
        router._presentInstructions = { data in
            let mirror = Mirror(reflecting: data)
            let closure = mirror.getValue(forKey: "onDone", ofType: OutreachCallback.self)
            let clientId = mirror.getValue(forKey: "clientId", ofType: String.self)
            let type = mirror.getValue(forKey: "outreachType", ofType: OutreachType.self)
            closure?(.init(outreachType: type!, clientId: clientId ?? "", resultStatus: .success))
        }
        
        let expectation = expectation(description: "onDone closure of the viewmodel")
        let viewModel = OutreachMessageViewModel(outreachType: .outlook,
                                                 assetURLs: [],
                                                 clientId: clientID,
                                                 languageCode: "en",
                                                 recipient: "recipient",
                                                 template: self.getTemplate(id: templateID), 
                                                 reason: reason,
                                                 onDone: { result in
            let createInteraction = OutreachInteractionCreation(result: result)
            XCTAssertEqual(createInteraction.clientId, clientID)
            XCTAssertEqual(createInteraction.reason, reason)
            XCTAssertEqual(createInteraction.realTemplateID, templateID)
            XCTAssertEqual(createInteraction.languageCode, "en")
            expectation.fulfill()
        }, router: router)
        viewModel.didTapNext()
        self.wait(for: [expectation], timeout: 1)
    }

    func testWhenSMSAndSelectedLanguageAndSelectedReason_withAssets_AdapterGetsTheRightValues() {
        let clientID = UUID().uuidString
        let reason = UUID().uuidString
        let templateID = UUID().uuidString
        let router = TestOutreachMessageFormRouter()
        router._presentAssetSelection = { onDone in
            onDone([
                .init(id: "some ID",
                      asset: .image(source: .url(URL(string: "https://picsum.photos/200")!)))
            ])
        }
        router._presentSMSComposer = { _, onDone in onDone(.success) }
        router._presentInstructions = { data in
            let mirror = Mirror(reflecting: data)
            let closure = mirror.getValue(forKey: "onDone", ofType: OutreachCallback.self)
            let clientId = mirror.getValue(forKey: "clientId", ofType: String.self)
            let type = mirror.getValue(forKey: "outreachType", ofType: OutreachType.self)
            closure?(.init(outreachType: type!, clientId: clientId ?? "", resultStatus: .success))
        }
        
        let expectation = expectation(description: "onDone closure of the viewmodel")
        let viewModel = OutreachMessageViewModel(outreachType: .outlook,
                                                 assetURLs: [],
                                                 clientId: clientID,
                                                 languageCode: "en",
                                                 recipient: "recipient",
                                                 template: self.getTemplate(id: templateID),
                                                 reason: reason,
                                                 onDone: { result in
            let createInteraction = OutreachInteractionCreation(result: result)
            XCTAssertEqual(createInteraction.clientId, clientID)
            XCTAssertEqual(createInteraction.reason, reason)
            XCTAssertEqual(createInteraction.realTemplateID, templateID)
            XCTAssertEqual(createInteraction.languageCode, "en")
            expectation.fulfill()
        }, router: router)
        viewModel.didTapNext()
        self.wait(for: [expectation], timeout: 1)
    }
    
    func testWhenSMSAndSelectedLanguageAndSelectedReason_withoutAssets_AdapterGetsTheRightValues() {
        let clientID = UUID().uuidString
        let reason = UUID().uuidString
        let templateID = UUID().uuidString
        let router = TestOutreachMessageFormRouter()
        router._presentAssetSelection = { onDone in onDone([]) }
        router._presentSMSComposer = { _, onDone in onDone(.success) }
        router._presentInstructions = { _ in
            XCTFail("Should not present instructions")
        }
        
        let expectation = expectation(description: "onDone closure of the viewmodel")
        let viewModel = OutreachMessageViewModel(outreachType: .outlook,
                                                 assetURLs: [],
                                                 clientId: clientID,
                                                 languageCode: "en",
                                                 recipient: "recipient",
                                                 template: self.getTemplate(id: templateID),
                                                 reason: reason,
                                                 onDone: { result in
            let createInteraction = OutreachInteractionCreation(result: result)
            XCTAssertEqual(createInteraction.clientId, clientID)
            XCTAssertEqual(createInteraction.reason, reason)
            XCTAssertEqual(createInteraction.realTemplateID, templateID)
            XCTAssertEqual(createInteraction.languageCode, "en")
            expectation.fulfill()
        }, router: router)
        viewModel.didTapNext()
        self.wait(for: [expectation], timeout: 1)
    }
    private func getTemplate(id: String) -> Template {
        Template(id: id, name: "Template1", languageCode: "en", subject: "Some Subject", preview: nil, content: "", contentType: .text, skipsFiltering: true)
    }
}

extension OutreachInteractionCreation {
    init(result: OutreachResult) {
        self.init(
            clientId: result.clientId,
            channel: result.outreachType,
            title: result.title,
            templateId: result.templateId == Template.blankTemplate.id ? nil : result.templateId)
    }
}

extension Mirror {
    func getValue<T>(forKey key: String, ofType: T.Type) -> T? {
        return self.children.first { label, _ in label == key }?.value as? T
    }
}
