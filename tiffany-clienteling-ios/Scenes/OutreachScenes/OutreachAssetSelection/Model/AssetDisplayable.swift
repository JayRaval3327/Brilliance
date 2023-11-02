//
//  AssetDisplayable.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 05/09/2023.
//

import Foundation
/// The asset id type in Choose Assets screen
 typealias AssetsItemID = String

/// The asset item in `ChooseAssetsDisplayable`
 struct AssetsItem: Identifiable {
    /// The asset identifier to identify the selected assets
    let id: AssetsItemID
    /// The asset image source
    let asset: ExtendedMediaType

    /// Creates a new `ChooseAssetsItem`
    /// - Parameters:
    ///   - id: The asset identifier to identify the selected assets
    ///   - asset: The asset image source
    init(id: AssetsItemID, asset: ExtendedMediaType) {
        self.id = id
        self.asset = asset
    }
}

/// A representation of an object to be displayed in Choose Assets screen
struct AssetsDisplayable {
    /// The assets options to choose
     let assets: [AssetsItem]
    /// Optional. A prominent asset to display in the top-left corner of the asset selection.
     let heroAsset: AssetsItem?
    /// The selected assets IDs.  If these are set, the assets that match the IDs in this array will be pre-selected when the scene appears.
     let selectedAssetsIds: [String]

    /// Creates a new `ChooseAssetsDisplayable`
    /// - Parameters:
    ///   - assets: The assets options to choose
    ///   - heroAsset: Optional. A prominent asset to display in the top-left corner of the asset selection.
    ///   - selectedAssetsIds: The selected assets IDs.  If these are set, the assets that match the IDs in this array will be pre-selected when the scene appears.
     init(assets: [AssetsItem], heroAsset: AssetsItem? = nil, selectedAssetsIds: [AssetsItemID]) {
        self.assets = assets
        self.heroAsset = heroAsset
        self.selectedAssetsIds = selectedAssetsIds
    }
}
