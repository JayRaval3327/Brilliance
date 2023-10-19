// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import Combine

/// A protocol to conform to to be able to retrieve outreach items
public protocol VirtualConsultationAdapter {
    /// Asks the adapter to retrieve the available channels for a given client ID.
    /// - Parameters:
    ///   - clientID: the client ID whose available channels should be fetched
    /// - Returns: a publisher that, on success, will return a result containing either the required `OutreachSelectionDisplayable` or an error.
    func getVirtualConsultationClientOutreachChannels(clientID: String) -> AnyPublisher<Result<OutreachSelectionDisplayable, ErrorDisplayable>, Error>

    /// Asks the adapter to retrieve the templates available for a given connectID
    /// - Parameters:
    ///   - connectID: the ID of virtual consultation session to retrieve informations
    ///   - clientID: the client ID to get the templates
    /// - Returns: A publisher that will return either a result with some template data or an error
    func getTemplates(connectID: String, clientID: String) -> AnyPublisher<Result<TemplatesDisplayable, ErrorDisplayable>, Error>

    /// Tells the adapter to create an interaction with the given interaction creation data
    /// - Parameters:
    ///   - interaction: the data to use to create an interaction
    ///   - connectID: the ID of virtual consultation to add information to the interaction
    /// - Returns: A publisher that will return either a result with not data to indicate success or an error
    func createInteraction(interaction: OutreachInteractionCreation, connectID: String) -> VoidResultPublisher

    /// Creates a new connect ID for Virtual Consultation.
    /// - Parameters:
    ///   - externalID: Related ID to create a link for. Can be either an client id, an appointment id, or a random string you define.
    ///   - title: `Optional`. The title of the consultation.
    ///   - startTime: `Optional`. The date the consultation starts at.
    ///   - endTime: `Optional`. The date the consultation ends at.
    /// - Returns: A publisher that will return either a result with a connection ID or an error
    func createVirtualConsultationConnectID(externalID: String, title: String?, startTime: Date, endTime: Date) -> AnyPublisher<Result<String, ErrorDisplayable>, Error>

    /// Asks for the configs to be used
    /// - Returns: A publisher that will either succeed with the required information or error
    func getConfiguration() -> AnyPublisher<Result<VirtualConsultationConfiguration, ErrorDisplayable>, Error>

    /// Asks the adapter to retrive the current connected user token.
    /// - Returns: A publisher that will return the token as a string or an error.
    func getCurrentIDToken() -> AnyPublisher<String?, ErrorDisplayable>
}
