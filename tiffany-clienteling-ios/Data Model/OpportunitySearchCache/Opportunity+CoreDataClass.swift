//
//  Opportunity+CoreDataClass.swift
//  
//
//  Created by Yona Harel on 05/12/2023.
//
//

import Foundation
import CoreData

@objc(Opportunity)
public final class Opportunity: NSManagedObject, Identifiable {
   
    public override func awakeFromInsert() {
        super.awakeFromInsert()
        self.id = UUID().uuidString
        self.clientID = UUID().uuidString
        self.clientName = ""
        self.priceString = ""
        self.type = ""
        self.name = ""
        self.tag = ""
        self.dateAdded = .now
        self.isContactable = false
        self.closeDate = .now
    }

    func populate(from opportunity: OpportunityDisplayable) {
        self.name = opportunity.name
        self.id = opportunity.id
        self.type = opportunity.type
        self.tag = opportunity.tag
        self.priceString = opportunity.amount
        self.clientName = opportunity.client?.name
        self.dateAdded = .now
        self.closeDate = opportunity.closeDate
        self.isContactable = opportunity.client?.isContactable ?? false
        self.clientID = opportunity.client?.id
    }
}

extension Opportunity {
    @discardableResult
    static func makePreview(count: Int, in context: NSManagedObjectContext) -> [Opportunity] {
        var opportunities = [Opportunity]()
        for _ in 0..<count {
            let opportunity = Opportunity(context: context)
            opportunities.append(opportunity)
        }
        return opportunities
    }
    
    static func preview(context: NSManagedObjectContext = CacheProvider.shared.viewContext) -> Opportunity {
        return self.makePreview(count: 1, in: context)[0]
    }

    static func itemExists(at id: String, context: NSManagedObjectContext) -> Opportunity? {
        let fetchRequest = self.fetchRequest()
        fetchRequest.fetchLimit = 1
        fetchRequest.predicate = NSPredicate(format: "id == %@", id)
        do {
            let items = try context.fetch(fetchRequest)
            return items.first
        } catch let error as NSError {
            print("Could not fetch. \(error), \(error.userInfo)")
            return nil
        }
    }
    
}

extension Opportunity: CachedObject {
    func updateLastTapped() {
        self.dateAdded = .now
    }
    
    static func resetCache(context: NSManagedObjectContext) throws {
        let batchDeleteRequest = NSBatchDeleteRequest(fetchRequest: NSFetchRequest(entityName: "Opportunity"))
        try context.executeAndMergeChanges(using: batchDeleteRequest)
    }
    
    static func deleteItem(id: String, in context: NSManagedObjectContext) throws {
        guard let existingObject = self.itemExists(at: id, context: context) else { return }
        context.delete(existingObject)
        try context.save()
    }
}

extension NSManagedObjectContext {
    
    /// Executes the given `NSBatchDeleteRequest` and directly merges the changes to bring the given managed object context up to date.
    ///
    /// - Parameter batchDeleteRequest: The `NSBatchDeleteRequest` to execute.
    /// - Throws: An error if anything went wrong executing the batch deletion.
    public func executeAndMergeChanges(using batchDeleteRequest: NSBatchDeleteRequest) throws {
        batchDeleteRequest.resultType = .resultTypeObjectIDs
        let result = try execute(batchDeleteRequest) as? NSBatchDeleteResult
        let changes: [AnyHashable: Any] = [NSDeletedObjectsKey: result?.result as? [NSManagedObjectID] ?? []]
        NSManagedObjectContext.mergeChanges(fromRemoteContextSave: changes, into: [self])
    }
}
