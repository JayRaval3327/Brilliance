//
//  RecentSearchesPerformer.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 07/12/2023.
//

import Foundation
import CoreData
import os

protocol CachedObject: NSManagedObject {
    static var entityName: String { get }
    static func itemExists(at id: String, context: NSManagedObjectContext) -> Self?
    static func deleteItem(id: String, in context: NSManagedObjectContext) throws
    static func resetCache(in context: NSManagedObjectContext) throws
    func updateLastTapped()
}

extension CachedObject {
    static func resetCache(in context: NSManagedObjectContext) throws {
        let batchDeleteRequest = NSBatchDeleteRequest(fetchRequest: NSFetchRequest(entityName: self.entityName))
        try context.executeAndMergeChanges(using: batchDeleteRequest)
    }
}

final class RecentSearchesPerformer<CacheObject: CachedObject>: ObservableObject {
    private let provider: CacheProvider
    private let logger: Logger

    init(provider: CacheProvider, logger: Logger) {
        self.provider = provider
        self.logger = logger
    }

    func resetRecentSearches() throws {
        try CacheObject.resetCache(in: self.provider.viewContext)
    }

    func addToRecentSearches(id: String, onUpsert: @escaping (NSManagedObjectContext) throws -> Void) {
        let context = self.provider.viewContext
        do {
            if let object = CacheObject.itemExists(at: id, context: context) {
                object.updateLastTapped()
            } else {
                try onUpsert(context)
            }
            try self.provider.persist(in: context)
        } catch {
            self.logger.error("Could not persist recent search: \(error.localizedDescription)")
        }
    }
    func deleteItem(id: String) throws {
        try CacheObject.deleteItem(id: id, in: self.provider.viewContext)
    }
}
