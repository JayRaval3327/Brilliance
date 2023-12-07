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
        self.loadStores(container: container)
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

    func loadStores(container: NSPersistentContainer) {
        container.loadPersistentStores { _, error in
            guard let error = error else { return }
            fatalError("Unable to load persistent stores: \(error)")
        }
    }

    func deleteAndRebuild() {
        do {
            let url = self.persistentContainer.persistentStoreDescriptions[0].url!
            self.viewContext.reset()
            try self.persistentContainer.persistentStoreCoordinator.destroyPersistentStore(at: url, type: .sqlite, options: nil)
            self.loadStores(container: self.persistentContainer)
            try self.persist()
        } catch {
            print("Error \(error.localizedDescription)")
        }
    }
    
    func deleteAllData() throws {
        var didSucceed = false
        let entitiesByName = self.persistentContainer.persistentStoreCoordinator.managedObjectModel.entitiesByName.map(\.key)
        for entity in entitiesByName {
            try self.deleteAllInstance(of: entity)
        }
        try self.persist()
    }
    
    func deleteAllInstance(of entity: String) throws {
        let fetchRequest = NSFetchRequest<NSFetchRequestResult>(entityName: entity)
        try self.deleteFetchRequest(fetchRequest)
    }
    
    private func deleteFetchRequest(_ request: NSFetchRequest<NSFetchRequestResult>) throws {
        let deleteRequest = NSBatchDeleteRequest(fetchRequest: request)
        try self.persistentContainer.persistentStoreCoordinator.execute(deleteRequest, with: self.viewContext)
        try self.persist()
    }
}
