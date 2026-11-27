//
//  QuoteStorage.swift
//  BookSearch
//
//  Created by rahul v on 11/27/26.
//

import Foundation

final class QuoteStorage {
    private let entriesKey = "quote_entries"
    
    func saveEntries(_ entries: [QuoteEntry]) {
        do {
            let data = try JSONEncoder().encode(entries)
            UserDefaults.standard.set(data, forKey: entriesKey)
        } catch {
            print("Could not save quote")
        }
    }
    
    
    func loadEntries() -> [QuoteEntry] {
        guard let data = UserDefaults.standard.data(forKey: entriesKey) else {
            return []
        }
        
        do {
            let entries = try JSONDecoder().decode([QuoteEntry].self, from: data)
            return entries.sorted { $0.createdAt > $1.createdAt }
        } catch {
            print("failed to load entries: \(error)")
            return []
        }
    }
    
    
}
