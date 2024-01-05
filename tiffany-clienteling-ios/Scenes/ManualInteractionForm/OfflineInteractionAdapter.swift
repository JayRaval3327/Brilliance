//
//  OfflineInteractionAdapter.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 02/01/2024.
//

import Foundation
import MaisonKit
import Combine

protocol OfflineInteractionAdapter {
    func getAvailableAdvisors() -> AnyPublisher<Result<FieldOptions<SelectedAvatar>, ErrorDisplayable>, Error>
    func getAvailableReasons() -> AnyPublisher<Result<FieldOptions<SelectionListItem>, ErrorDisplayable>, Error>
    func getChannels(clientID: String) -> AnyPublisher<Result<FieldOptions<SelectionListItem>, ErrorDisplayable>, Error>
    func createOutreach(data: OfflineOutreachDisplayable) -> Future<Void, ErrorDisplayable>
}

extension NetworkAdapter: OfflineInteractionAdapter {
    func getAvailableReasons() -> AnyPublisher<Result<FieldOptions<SelectionListItem>, ErrorDisplayable>, Error> {
        return self.getReasons().mapToResultViewModel { result in
            let reasons = try result.get().reasons.dropFirst()
            return FieldOptions(options: Array(reasons))
        }
    }

    func getAvailableAdvisors() -> AnyPublisher<Result<FieldOptions<SelectedAvatar>, ErrorDisplayable>, Error> {
        self.networking.usersControllerFindAdvisors()
            .mapError { ErrorDisplayable($0) }
            .mapToResultViewModel { response in
                let advisors = response.data.result.advisors.map { SelectedAvatar(id: $0.id, name: $0.name, imageURL: nil) }
                let defaultSelection = advisors.first(where: { $0.id == MaisonKitUser.currentLoggedInUser!.id })
                return FieldOptions(options: advisors, defaultSelection: defaultSelection)
            }
    }
    
    func getChannels(clientID: String) -> AnyPublisher<Result<FieldOptions<SelectionListItem>, ErrorDisplayable>, Error> {
        return self.networking.clientsControllerFindOutreachOne(clientId: clientID, channels: [])
            .unwrapDefaultSuccessResponse()
            .mapToResultViewModel { response in
                return .init(options: response.data.result.channels.map { .init(id: $0.type.rawValue, title: $0.type.rawValue )})
            }
    }
    func createOutreach(data: OfflineOutreachDisplayable) -> Future<Void, ErrorDisplayable> {
        guard let interaction = CreateStandardInteraction(data: data) else {
            return Future { $0(.failure(ErrorDisplayable.dataError)) }
        }
        return self.networking.interactionsControllerCreateV3(body: .createStandardInteraction(interaction))
            .unwrapDefaultSuccessResponse()
            .handleEvents(receiveOutput: { [weak self] _ in
                self?.updateClientTimeline(for: data.clientID)
                self?.updateClientHeader(for: data.clientID)
            })
            .mapToFutureViewModel { _ in }
    }
}

extension CreateStandardInteraction {
    init?(data: OfflineOutreachDisplayable) {
        guard let channel = StandardInteractionChannel(rawValue: data.channel.id) else { return nil }
        let calendar = Calendar.current
        let dateComponents = calendar.dateComponents([.day, .month, .year], from: data.date.date)
        let timeComponents = calendar.dateComponents([.minute, .hour], from: data.time.date)
        guard let creationDate = calendar.date(from: DateComponents(year: dateComponents.year,
                                                                    month: dateComponents.month,
                                                                    day: dateComponents.day,
                                                                    hour: timeComponents.hour,
                                                                    minute: timeComponents.minute)) else { return nil}
        self.init(advisorId: data.advisor?.id,
                  channel: channel,
                  clientId: data.clientID,
                  datetime: ISO8601DateTime(value: creationDate),
                  metadata: .interactionOutreachCreationMetadata(InteractionOutreachCreationMetadata(context: .outreachTemplate, templateId: nil)),
                  outreachLanguageCode: nil,
                  reason: data.reason?.id,
                  type: .standardInteraction)
    }
}
