//
//  MemberRowDisplayable.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 17/08/2023.
//

import Foundation
import MaisonKitUI
import MaisonKit
/// A displayable type used to display data on a list
///
///  |-----------------------------------------------|
///  | Title  [TAG] [TAG]                      |
///  | Subtitle                                            |
///  |-----------------------------------------------|
struct MemberRowDisplayable: Identifiable {
    
    /// The client ID.
    let id: String
    /// The title for the cell that will be displayed.
    /// This title is usually the client name.
    let title: String
    /// The array of subtitles for the cell that will be displayed.
    /// This is usually a KPI followed by a value. For example you might want to show here
    /// a label of `Last contacted date` and the date at which the client was last contacted.
    let subtitles: [LabeledValue]
    /// A set of tags to show for the client. This is usually indicators like for example whether the client is a VIP.
    /// These tags are shown on the trailing edge of the `title`.
    let tags: [TagFactory]
    /// The boolean indicating if a client is contactable
    let isContactable: Bool?
    /// Creates a new `ClientRowDisplayable`
    /// - Parameters:
    ///   - id: The client ID.
    ///   - title: The title for the cell that will be displayed.
    ///   This title is usually the client name.
    ///   - subtitles: Optional. The array of subtitles for the cell that will be displayed.
    ///   This is usually a KPI followed by a value. For example you might want to show here
    ///   a label of `Last contacted date` and the date at which the client was last contacted.
    ///   - tags: A set of tags to show for the client. This is usually indicators like for example whether the client is a VIP.
    ///   These tags are shown on the trailing edge of the `title`.
    init(
        id: String,
        title: String,
        subtitles: [LabeledValue] = [],
        tags: [TagFactory] = [],
        isContactable: Bool?
    ) {
        self.id = id
        self.title = title
        self.subtitles = subtitles
        self.tags = tags
        self.isContactable = isContactable
    }
}
