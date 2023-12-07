//
//  RecentSearchesPerformer.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 07/12/2023.
//

import Foundation
import CoreData
import os

protocol CachedItem: NSManagedObject {
    static func itemExists(at id: String, context: NSManagedObjectContext) -> Self?
    static func fetchRequest() -> NSFetchRequest<Self>
    static func resetCache(context: NSManagedObjectContext) throws
    static func deleteItem(id: String, in context: NSManagedObjectContext) throws
    var id: String { get }
    func updateLastTapped()
}

final class RecentSearchesPerformer<Item: CachedItem>: ObservableObject {
    private let provider: CacheProvider
    private let logger: Logger

    init(provider: CacheProvider, logger: Logger) {
        self.provider = provider
        self.logger = logger
    }

    func resetRecentSearches() throws {
        let context = self.provider.viewContext
        try Item.resetCache(context: context)
        try self.provider.persist()
    }

    func addToRecentSearches(id: String, makeItem: @escaping (NSManagedObjectContext) -> Void) {
        let context = self.provider.viewContext
        do {
            if let item = Item.itemExists(at: id, context: context) {
                item.updateLastTapped()
            } else {
                makeItem(context)
            }
            try self.provider.persist(in: context)
        } catch {
            self.logger.error("Could not persist recent search: \(error.localizedDescription)")
        }
    }
    func deleteItem(id: String) throws {
        try Item.deleteItem(id: id, in: self.provider.viewContext)
    }
}
