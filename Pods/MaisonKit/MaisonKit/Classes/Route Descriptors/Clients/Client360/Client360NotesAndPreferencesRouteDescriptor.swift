// Copyright © 2021 LVMH. All rights reserved.

import Foundation

// swiftlint:disable type_name
/// The route descriptor for the notes and preferences screen in Client 360
public struct Client360NotesAndPreferencesRouteDescriptor: RouteDescriptor {
// swiftlint:enable type_name
    public static var identifier: Identifier = "Client360NotesAndPreferencesRouteDescriptor"

    /// The ID of the client to fetch notes and preferences for
    public let clientId: String
}
