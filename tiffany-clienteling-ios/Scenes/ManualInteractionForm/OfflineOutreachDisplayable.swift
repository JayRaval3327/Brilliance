//
//  OfflineOutreachDisplayable.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 03/01/2024.
//

import Foundation
import MaisonKit

struct OfflineOutreachDisplayable {
    let clientID: String
    let channel: SelectionListItem
    let reason: SelectionListItem?
    let advisor: SelectedAvatar?
    let notes: String
    let subject: String
    let date: DateContext
    let time: DateContext
}
