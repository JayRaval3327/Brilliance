// 
//  JewelryBoxRouteDescriptor.swift
//  tiffany-clienteling-ios
import MaisonKit

public struct JewelryBoxRouteDescriptor: RouteDescriptor {
    public static let identifier: Identifier = "JewelryBoxRouteDescriptor"
    
    let clientId: String
    
    init(clientId: String) {
        self.clientId = clientId
    }
}
