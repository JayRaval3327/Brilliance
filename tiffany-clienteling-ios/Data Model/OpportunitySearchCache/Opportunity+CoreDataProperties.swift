//
//  Opportunity+CoreDataProperties.swift
//  
//
//  Created by Yona Harel on 05/12/2023.
//
//

import Foundation
import CoreData

extension Opportunity {
    static let entityName: String = "Opportunity"

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Opportunity> {
        let request = NSFetchRequest<Opportunity>(entityName: self.entityName)
        let descriptor = NSSortDescriptor(keyPath: \Opportunity.dateAdded, ascending: false)
        request.sortDescriptors = [descriptor]
        return request
    }
    
    @NSManaged public var id: String
    @NSManaged public var priceString: String?
    @NSManaged public var name: String?
    @NSManaged public var type: String?
    @NSManaged public var tag: String?
    @NSManaged public var clientName: String?
    @NSManaged public var clientID: String?
    @NSManaged public var dateAdded: Date
    @NSManaged public var isContactable: Bool
    @NSManaged public var closeDate: Date?
}
