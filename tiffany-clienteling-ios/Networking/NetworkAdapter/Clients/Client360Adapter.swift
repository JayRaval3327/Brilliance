// Copyright © 2020 LVMH. All rights reserved.

import Foundation
import Combine
import MaisonKit
import StylableSwiftUI
import MaisonKitUI
import SwiftUI

extension NetworkAdapter: Client360Adapter {
    func getClientHeader(clientId: String) -> AnyPublisher<Result<Client360Displayable.Header, ErrorDisplayable>, Error> {
        self.clientHeaderStore.retrieveOrCreatePublisher(objectID: clientId)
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

        return publisher.mapToResultViewModel(responseMap: { response in
                switch response {
                case .success(let details):
                    return Client360Displayable.Details(details)
                case .failure(let error): throw error
                }
            })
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
                return TimelineDisplayable(timeline)
            case .failure:
                return MockClient360Adapter().getTimeline(clientId: clientId)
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
        // TODO: Nice to have: have an endpoint that retrieves Jewelry box with client id and not ecm id. but it's not that important
        /// First, wait for client header to arrive
        return clientHeaderStore.retrieveOrCreatePublisher(objectID: clientID)
            .flatMap { [networking] result -> AnyPublisher<JewelleryBoxOrderline, Error> in
                /// Now, extract the client number AKA ecm ID from the header, if successfull
                switch result {
                case .success(let header):
                    guard let clientNumber = header.clientNumber else {
                        return Fail(error: ErrorDisplayable.dataError).eraseToAnyPublisher()
                    }
                    /// Use client number to fetch jewelry box purchases
                    // TODO: Have a new endpoint which will return the exact data we need
                    return networking.transactionsControllerJewelleryBoxOrderLine(ecmId: clientNumber,
                                                                                  pageIndex: nil,
                                                                                  pageSize: nil,
                                                                                  sort: nil)
                        .unwrapDefaultSuccessResponse()
                        .eraseToAnyPublisher()
                case .failure(let error):
                    return Fail(error: error).eraseToAnyPublisher()
                }
            }
            .map { response in
                /// we got the jewelry box response, it's time to return the view with the data
                return DynamicViewDisplayable(makeView: { performActionType in
                    Client360JewerlyBoxView {
                        performActionType(.sceneProvider(sceneFactory: { _ in
                            JewelryBoxScene(clientNumber: response.ecmId).eraseToAnyScene()
                        }, preferredPresentationStyle: .push))
                    }
                })
            }
            .eraseToAnyPublisher()
    }


    func getClientNavigationActions(clientId: String) -> AnyPublisher<[MenuAction], Never> {
        var actions: [MenuAction] = [
            .additionalInformationAction(clientId: clientId, clientName: nil),
            .notesAndPreferencesAction(clientId: clientId),
            .opportunitiesAction(clientId: clientId)
        ]
        if Features.manager.isEnabled(.bookAnAppointment) {
            actions.append(.bookAppointmentAction(clientId: clientId))
        }
        
        let publisher = self.updateClientHeader(for: clientId)
            .map { [actions] result in
                guard case .success(let header) = result, let clientNumber = header.clientNumber else {
                    return actions
                }
                return actions + [.jewelryBoxAction(clientNumber: clientNumber)]
            }
        return publisher.eraseToAnyPublisher()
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

extension Client360Displayable.Header {
    fileprivate init(_ clientHeaderModel: ClientHeader) {
        self.init(
            clientId: clientHeaderModel.clientNumber ?? clientHeaderModel.clientId,
            clientName: clientHeaderModel.clientName,
            clientLocalName: clientHeaderModel.clientLocalName,
            tags: clientHeaderModel.labels?.map { TagFactory(title: MKLocalizedString($0.translationKey,
                                                                                      comment: "The translation key for the badge"),
                                                             style: $0.tagStyle) } ?? [],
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

//extension Client360Displayable.Preferences {
//    init(_ preference: ClientPreferences) {
//        let preferences = preference.preferences!.map { TypedField(from: $0) }
//        self.init(items: preferences)
//    }
//}

extension Client360Displayable.Details {
    init(_ iClient: ClientDetails) {
        self.init(items: iClient.clientDetails.map { section in
            let typedFields = section.items.map { item in
                // In case of a date field, if the year is equal to the default birthday year,
                // probably it's a birthday field with irrelevant year to show
                if case .typedValueDate(let dateTypedValue) = item,
                   let date = dateTypedValue.value?.value,
                   1901 == Calendar.gregorian.component(.year, from: date) {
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
    init(_ timeline: ClientTimelineV3) {
        let sections = Section.buildSections(from: timeline.timeline)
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
    static func buildSections(from json: [ClientTimelineV3.ClientTimelineV3Timeline]) -> [Self] {
        // Go through all items in the json array of timeline items and
        // for each item decide what section it belongs to, then insert it
        // into that section.
        let sections = json.reduce([Self]()) { acc, next in
            // First make sure the item is parseable, if it's not, skip it
            guard let item = TimelineItemDisplayable(item: next) else {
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
}

extension Collection where Element: Sortable {
    func sorted<T: Equatable>(by order: [T]) -> [Element] where Element.T == T {
        return self.sorted { first, second in
            guard let index1 = order.firstIndex(where: { $0 == first.sortID }),
                  let index2 = order.firstIndex(where: { $0 == second.sortID }) else { return false }
            return index1 < index2
        }
    }
}

protocol Sortable {
    associatedtype T: Equatable
    var sortID: T { get }
}
