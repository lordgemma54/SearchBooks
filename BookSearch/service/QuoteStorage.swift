//
//  QuoteStorage.swift
//  BookSearch
//
//  Created by rahul v on 11/27/26.
//

import Foundation
import FirebaseAuth

final class QuoteStorage {
//    private let entriesKey = "quote_entries"
    private var entriesKey : String? {
        guard let uid = Auth.auth().currentUser?.uid else { return nil }
        return "\(uid)_quotes"
    }
    
    
    func saveEntries(_ entries: [QuoteEntry]) {
        guard let key = entriesKey else { return }
        
        do {
            let data = try JSONEncoder().encode(entries)
            UserDefaults.standard.set(data, forKey: key)
        } catch {
            print("Could not save quote")
        }
    }
    
    
    func loadEntries() -> [QuoteEntry] {
        guard let key = entriesKey, let data = UserDefaults.standard.data(forKey: key) else {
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
