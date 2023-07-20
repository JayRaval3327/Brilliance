//
//  Client360JewerlyBoxItem.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 27/06/2023.
//

import Foundation
import MaisonKit

extension Client360Displayable {
    struct JewelryBoxItem: Identifiable {
        let id = UUID()
        let title: String
        let subtitle: String
        let icon: ImageSource
    }
    
}
