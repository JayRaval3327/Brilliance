// Copyright © 2020 LVMH. All rights reserved.

import Foundation
import Combine
import MaisonKit
import StylableSwiftUI
import MaisonKitUI
import SwiftUI

class Client360Helper {
    private static var executor: ((ActionType) -> Void)?
    
    static func perform(action: ActionType) {
        if let executor {
            executor(action)
        }
    }
    
    static func update(closure: ((ActionType) -> Void)?) {
        self.executor = closure
    }
}

extension NetworkAdapter: Client360Adapter {
    func getClientHeader(clientId: String) -> AnyPublisher<Result<Client360Displayable.Header, ErrorDisplayable>, Error> {
        return self.updateClientHeader(for: clientId)
            .mapToResultViewModel(responseMap: { response in
                switch response {
                case .success(let header):
                    return Client360Displayable.Header(header)
                case .failure(let error): throw error
                }
            })
    }

    func getClientDetails(clientId: String) -> AnyPublisher<Result<Client360Displayable.Details, ErrorDisplayable>, Error> {
        let publisher = self.updateClientDetails(for: clientId)
        
        return publisher.mapToResultViewModel { response in
            switch response {
            case .success(let details):
                return Client360Displayable.Details(details)
            case .failure(let error): throw error
            }
        }
    }

    func getKpi(clientId: String) -> AnyPublisher<Result<Client360Displayable.KPI, ErrorDisplayable>, Error> {
        return self.networking
            .clientsControllerFindKpiOne(clientId: clientId)
            .unwrapDefaultSuccessResponse()
            .mapToResultViewModel { kpis in
                return Client360Displayable.KPI(kpis.data.result)
            }
    }

    func getTimeline(clientId: String) -> AnyPublisher<Result<TimelineDisplayable, ErrorDisplayable>, Error> {
        let publisher = self.updateClientTimeline(for: clientId)
        return publisher.mapToResultViewModel(responseMap: { response in
            switch response {
            case .success(let timeline):
                return TimelineDisplayable(timeline, clientID: clientId)
            case .failure(let error):
                throw error
            }
        })
    }

    func getNotes(clientId: String) -> AnyPublisher<Result<Client360Displayable.Notes, ErrorDisplayable>, Error> {
        return self.networking.clientsControllerFindNotesOne(clientId: clientId)
            .unwrapDefaultSuccessResponse()
            .mapToResultViewModel { notes in
                return Client360Displayable.Notes(notes.data.result)
            }
    }

    func getPreferences(clientId: String) -> AnyPublisher<Result<Client360Displayable.Preferences, ErrorDisplayable>, Error> {
        return Fail(error: NotImplementedError()).eraseToAnyPublisher()
    }

    func getAvailableTimelineActions(clientId: String) -> AnyPublisher<Result<[ContextualAction], ErrorDisplayable>, Error> {
        return self.networking.clientsControllerFindTimelineActionsOneV2(clientId: clientId)
            .unwrapDefaultSuccessResponse()
            .mapToResultViewModel { actions in
                return actions.actions.map {
                    .createTimelineClientEventAction(
                        clientID: clientId,
                        eventType: TimelineClientEventType(id: TimelineEventType(action: $0.type).rawValue,
                                                           title: MKLocalizedString($0.translationKey,
                                                                                    comment: "The timeline event action.")))
                }
            }
    }

    func createDynamicView(clientID: String) -> AnyPublisher<DynamicViewDisplayable, Error> {
        return self.updateSpendingBreakdown(for: clientID)
            .map { result in
                let pushJewelryBoxScene = ActionType.sceneProvider(sceneFactory: { _ in
                    JewelryBoxScene(clientID: clientID).eraseToAnyScene()
                }, preferredPresentationStyle: .push)
                let items: [Client360Displayable.JewelryBoxItem] = {
                    switch result {
                    case .failure:
                        return []
                    case .success(let breakdown):
                        let breakdownPricingItem = breakdown.spendingBreakdown?.compactMap { entry -> BreakdownMultiValueCircular? in
                            guard case .breakdownMultiValueCircular(let item) = entry else {
                                return nil
                            }
                            return item
                        }.first
                        return breakdownPricingItem?.items.map(Client360Displayable.JewelryBoxItem.init) ?? []
                    }
                }()
                // swiftlint:disable redundant_discardable_let
                return DynamicViewDisplayable { performAction in
                    let _ = Client360Helper.update(closure: performAction)
                    if !items.isEmpty {
                        Client360JewerlyBoxView(items: items) {
                            performAction(pushJewelryBoxScene)
                       }
                    }
                }
            }
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }

    func getClientNavigationActions(clientId: String) -> AnyPublisher<[MenuAction], Never> {
        self.clientHeaderStore.retrieveOrCreatePublisher(objectID: clientId)
            .map { result in
                var actions: [MenuAction] = [
                    .additionalInformationAction(clientId: clientId, clientName: nil),
                    .notesAndPreferencesAction(clientId: clientId),
                    .addOpportunityAction(clientId: clientId),
                    .jewelryBoxAction(clientID: clientId)
                ]
                if let header = result.value, header.unassigned == true {
                    actions.append(.addToAddressBook(clientID: clientId))
                }
                if Features.manager.isEnabled(.bookAnAppointment) {
                    actions.append(.bookAppointmentAction(clientID: clientId))
                }
                return actions
            }
            .eraseToAnyPublisher()
    }
    
    func getClientIsContactable(clientID: String) -> AnyPublisher<Bool, Error> {
        return self.getClientOutreachChannels(clientID: clientID, channelTypes: [.voice, .text])
            .map {
                guard let entries = $0.value?.entries else { return false }
                return !entries.isEmpty
            }.eraseToAnyPublisher()
    }
    
    func confirmTimelineItem(interactionID: String, action: TimelineEntryConfirmationAction) -> VoidResultPublisher {
        switch action {
        case .confirm:
            return self.networking.interactionsControllerUpdateInteractionV3(
                interactionId: interactionID,
                body: .updateInteractionStatus(UpdateInteractionStatus(action: .updateInteractionStatus,
                                                                       status: .validated)))
            .unwrapDefaultSuccessResponse()
            .mapToResultViewModel { _ in }
            .eraseToAnyPublisher()
        case .deny:
            return self.networking.interactionsControllerDeleteV3(interactionId: interactionID)
                .unwrapDefaultSuccessResponse()
                .mapToResultViewModel { _ in }
                .eraseToAnyPublisher()
        }
    }
}

extension MaisonKit.Scene {
    func eraseToAnyScene() -> AnyScene {
        if let anySelf = self as? AnyScene {
            return anySelf
        }
        return AnyScene(scene: self)
    }
}

// MARK: - Client 360
extension Client360Displayable.JewelryBoxItem {
    init(item: BreakdownMultiValueCircularItem) {
        self.init(title: item.title.isEmpty ? Localization.Strings.notAvailable : item.title,
                  subtitle: NumberFormatter.percentFormatter.string(from: item.value as NSNumber) ?? "",
                  icon: URL(string: item.icon + "?fmt=png-alpha").map { .url($0) } ?? .styledImage(identifier: ""))
    }
}   

extension Client360Displayable.Header {
    fileprivate init(_ clientHeaderModel: ClientHeader) {
        let tags = clientHeaderModel.labels?.map(TagFactory.init) ?? []
        self.init(
            clientId: clientHeaderModel.clientNumber ?? clientHeaderModel.clientId,
            clientName: clientHeaderModel.clientName,
            clientLocalName: clientHeaderModel.clientLocalName,
            tags: tags,
            additionalInformation: clientHeaderModel.basicInfo?.map {
                TypedField(from: $0)
            } ?? [])
    }
}

extension Client360Displayable.KPI {
    init(_ kpi: ClientKPI) {
        let items: [KPIDisplayable] = kpi.kpis.compactMap {
            switch $0 {
            case .nPSScoreKPI:
                return nil
            case .typedValue(let value):
                return .typedField(TypedField(from: value, dateFormatter: .short, currencyFormatter: .short))
            }
        }
        self.init(kpiDisplayables: items)
    }
}

extension Client360Displayable.Notes {
    init(_ note: ClientNotes) {
        let notes = note.notes.map { NoteDisplayable(
            id: $0.id,
            advisorNameField: TypedField(value: .text(lines: [$0.advisorName]), icon: "icon-associate"),
            storeNameField: TypedField(value: .text(lines: [$0.storeName]), icon: "icon-location"),
            dateField: MaisonKit.TypedValue.getDateValue(dateString: $0.datetime.value.iso8601withFractionalSeconds, formatter: .default),
            content: $0.content)
        }
        self.init(items: notes)
    }
}

extension Client360Displayable.Details {
    init(_ iClient: ClientDetails) {
        self.init(items: iClient.clientDetails.map { section in
            let typedFields = section.items.map { item in
                // In case of a date field, if the year is equal to the default birthday year,
                // probably it's a birthday field with irrelevant year to show
                if case .typedValueDate(let dateTypedValue) = item,
                   let date = dateTypedValue.value?.value,
                   ResourceFieldChange.defaultBirthdayYear == Calendar.gregorian.component(.year, from: date) {
                    let day = Calendar.gregorian.component(.day, from: date)
                    let month = Calendar.gregorian.component(.month, from: date)
                    let birthday = Birthday(day: day, month: month, year: nil)
                    return TypedField(title: MKLocalizedString(dateTypedValue.translationKey ?? "",
                                                               comment: "The translation for this typed field's title"),
                                      value: .text(lines: [birthday.toString()]))
                } else {
                    return TypedField(from: item)
                }
            }
            return FormTypedFieldSection(title: MKLocalizedString(section.title, comment: "Client details section title"),
                                         fields: typedFields)
        })
    }
}

extension TimelineDisplayable {
    init(_ timeline: ClientTimelineV3, clientID: String) {
        let sections = Section.buildSections(from: timeline.timeline, clientID: clientID)
        self = TimelineDisplayable(sections: sections,
                                   filters: Filter.buildFilters(from: sections))
    }
}

extension TimelineDisplayable.Filter {
    // TODO: How do we localize this?
    static func buildFilters(from sections: [TimelineDisplayable.Section]) -> [Self] {
        // Run through all timeline items
        // get the unique types
        // return an array of them
        return sections.flatMap { $0.items }
        .map { $0.filterId }
        .unique()
        .map { id -> TimelineDisplayable.Filter in
            switch id {
            case .outreach:
                return .outreach
            case .newsletter:
                return .newsletter
            case .transaction:
                return .transaction
            case .consultation:
                return .consultation
            case .importantDate:
                return .importantDate
            case .nps:
                return .nps
            case .opportunity:
                return .opportunity
            default:
                return TimelineDisplayable.Filter(id: id,
                                                  name: MKLocalizedString(id.value,
                                                                          comment: "Timeline filter name"))
            }
        }
    }
}

extension Sequence where Iterator.Element: Hashable {
    func unique() -> [Iterator.Element] {
        var seen: [Iterator.Element: Bool] = [:]
        return self.filter { seen.updateValue(true, forKey: $0) == nil }
    }
}

extension TimelineDisplayable.Section {
    static func buildSections(from json: [ClientTimelineV3.ClientTimelineV3Timeline], clientID: String) -> [Self] {
        // Go through all items in the json array of timeline items and
        // for each item decide what section it belongs to, then insert it
        // into that section.
        let sections = json.reduce([Self]()) { acc, next in
            // First make sure the item is parseable, if it's not, skip it
            guard let item = TimelineItemDisplayable(item: next, clientID: clientID) else {
                return acc
            }
            // make the current accumulator mutable
            var current = acc
            // Create an entry
            let entry = TimelineDisplayable.Entry(item: item)
            // Find the section it's meant to go into if there is one
            if var section = self.getSection(for: next, from: acc) {
                // Add the item to the existing section at the end
                section.items.append(entry)
                // Replace the in the array of sections with the one we just updated
                let index = current.firstIndex(where: { $0.id == section.id })!
                current[index] = section
            } else {
                // If we coudn't find a section, create one with the item in it
                let section = TimelineDisplayable.Section(title: self.getSectionTitle(forItem: next),
                                                          items: [entry])
                current.append(section)
            }
            return current
        }
        return sections
    }

    // Get the section for the given item from the array of existing sections
    private static func getSection(for item: ClientTimelineV3.ClientTimelineV3Timeline, from existing: [Self]) -> Self? {
        return self.getSection(withTitle: Self.getSectionTitle(forItem: item), from: existing)
    }

    // Get a section from the given list of sections by name
    private static func getSection(withTitle title: String, from existing: [Self]) -> Self? {
        return existing.first {
            $0.title == title
        }
    }

    // Get the section title for a given item
    private static func getSectionTitle(forItem item: ClientTimelineV3.ClientTimelineV3Timeline) -> String {
        let datetime: Date = {
            switch item {
            case .standardInteraction(let interaction):
                return interaction.datetime.value
            case .manualDateInteraction(let interaction):
                return interaction.date.value
            case .manualDateTimeInteraction(let interaction):
                return interaction.datetime.value
            case .timelineTransactionEntry(let transaction):
                return transaction.datetime.value
            case .timelineNewsletterEntry(let newsletter):
                return newsletter.datetime.value
            case .timelineAppointmentEntry(let appointment):
                return appointment.startTime.value
            case .timelineNpsEntry(let nps):
                return nps.datetime.value
            case .timelineCaseEntry(let entry):
                return entry.datetime.value
            case .timelineBirthday(let birthday):
                return birthday.date.value
            case .timelineOpportunityEntry(let opportunity):
                return opportunity.createdDate?.value ?? Date()
            }
        }()
        guard datetime < Date() else {
            return MKLocalizedString("Upcoming", comment: "The title for the timeline items that are upcoming")
        }

        let year = Calendar.autoupdatingCurrent.dateComponents([.year], from: datetime).year!

        return "\(year)"
    }
}

extension TimelineEventType {
    init(action: ClientTimelineActionsContentV2.ClientTimelineActionsContentV2Type) {
        switch action {
        case .postalContact:
            self = .postal
        case .storeVisit:
            self = .storeVisit
        case .visitPickUp:
            self = .storePickup
        case .clientContact:
            self = .clientContact
        }
    }
}

// MARK: - Custom Menu Actions For Client360
extension MenuAction {

    /// Creates a new `MenuAction` that will be used to display the Client 360 notes and preferences scene
    /// - Parameters:
    ///   - clientId: the ID of the client to display the notes and preferences for
    /// - Returns: an instance of `MenuAction` that will return the Client360 notes & preferences scene.
    static func notesAndPreferencesAction(clientId: String) -> MenuAction {
        let title = MKLocalizedString("client360.actions.notes-and-preferences.title",
                                      comment: "The title of the notes and preferences button in the client 360 menu")

        return MenuAction(localizedTitle: title,
                          imageIdentifier: "pulldown_icon-notes") { _ in
            NotesAndPreferencesScene(clientId: clientId)
        }
    }

    static func addOpportunityAction(clientId: String) -> MenuAction {
        let title = MKLocalizedString("client360.actions.opportunities.title",
                                      comment: "The title of the opportunities button in the client 360 menu")
        return MenuAction(localizedTitle: title,
                          imageIdentifier: "pulldown-item_icon-opportunity",
                          preferredPresentationStyle: .modal) { onClose in
            OpportunityFormScene(clientId: clientId) { opportunityID, controller in
                onClose?(controller)
                if let opportunityID {
                    self.pushOppportunityDetails(clientID: clientId, opportunityID: opportunityID)
                }
            }
        }
    }
    
    static private func pushOppportunityDetails(clientID: String, opportunityID: String) {
        Client360Helper.perform(action: .sceneProvider(sceneFactory: { onDone in
            OpportunityDetailsScene(clientId: clientID,
                                    opportunityId: opportunityID,
                                    onDelete: { _, controller in
                onDone?(controller)
            })
            .eraseToAnyScene()
        }, preferredPresentationStyle: .push))
    }

    static func jewelryBoxAction(clientID: String) -> MenuAction {
        let title = MKLocalizedString("client360.actions.jewelry-box.title",
                                      comment: "The title of the jewelry box button in the client 360 menu")
        return MenuAction(localizedTitle: title,
                          imageIdentifier: "icon-jewelry-box") { _ in
            JewelryBoxScene(clientID: clientID)
        }
    }
}

extension Collection where Element: Sortable {
    func sorted<SortElement: Equatable>(by order: [SortElement]) -> [Element] where Element.SortElement == SortElement {
        return self.sorted {
            guard let first = order.firstIndex(of: $0.sortID),
                  let second = order.firstIndex(of: $1.sortID) else { return false }
            return first < second
        }
    }
}

protocol Sortable {
    associatedtype SortElement: Equatable
    var sortID: SortElement { get }
}

extension JSON {
    private enum Constants {
        static let errorsKey = "errors"
        static let messageKey = "message"
    }
    func getErrorMessage() -> String? {
        guard let errors = self.dictionaryValue[Constants.errorsKey],
              let error = errors.arrayValue.first,
              let message = error.dictionaryValue[Constants.messageKey] else {
            return nil
        }
        return message.stringValue
    }
}
