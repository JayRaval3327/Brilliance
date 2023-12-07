//
//  CacheProvider.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 05/12/2023.
//

import Foundation
import CoreData

final class CacheProvider: NSObject {
    static let entity: String = "BrillianceDataModel"
    private lazy var persistentContainer: NSPersistentContainer = {
        let container = NSPersistentContainer(name: CacheProvider.entity)
        if isRunningPreviews() {
            container.persistentStoreDescriptions.first?.url = URL(fileURLWithPath: "/dev/null")
        }
        container.loadPersistentStores { _, error in
            if let error = error {
                fatalError("Unable to load persistent stores: \(error)")
            }
        }
        container.viewContext.mergePolicy = NSMergeByPropertyObjectTrumpMergePolicy
        return container
    }()
    
    static let shared = CacheProvider()
    
    var backgroundContext: NSManagedObjectContext {
        let newbackgroundContext = self.persistentContainer.newBackgroundContext()
        newbackgroundContext.automaticallyMergesChangesFromParent = true
        newbackgroundContext.mergePolicy = NSMergeByPropertyObjectTrumpMergePolicy
        return newbackgroundContext
    }
    
    var viewContext: NSManagedObjectContext {
        return self.persistentContainer.viewContext
    }
    
    func persist(in backgroundContext: NSManagedObjectContext? = nil) throws {
        let context = backgroundContext ?? self.viewContext
        if context.hasChanges {
            try context.save()
        }
    }
}
