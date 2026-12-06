//
//  WishlistViewModel.swift
//  BookSearch
//
//  Created by rahul v on 12/2/26.
//

import SwiftUI
import Foundation
import Combine
import FirebaseAuth

class WishlistViewModel : ObservableObject {
    
    @Published var wishlistedBooks : [BookModel] = []
    @Published var isLoading : Bool = false
    
//    private let wishlistKey = "wishlist_entries"
    private var wishlistKey : String? {
        guard let uid = Auth.auth().currentUser?.uid else { return nil}
        return "\(uid)_wishlist"
    }

    init() {
        loadWishlist()
    }
    
    func toggleWished (book: BookModel) {
        if let index = wishlistedBooks.firstIndex(where: {$0.id == book.id}) {
            wishlistedBooks.remove(at: index)
        } else {
            wishlistedBooks.append(book)
        }
        saveWishlist()
    }
    
    
    func saveWishlist () {
        guard let key = wishlistKey else { return }
        
        do {
            let data = try JSONEncoder().encode(wishlistedBooks)
            UserDefaults.standard.set(data, forKey: key)
        } catch {
            print("Unable to save Wishlist")
        }
    }
    
    
    func loadWishlist() {
        isLoading = true
        defer { isLoading = false }
        
        guard let key = wishlistKey, let data = UserDefaults.standard.data(forKey: key) else
        {
            wishlistedBooks = []
            return
        }
        
        do {
            let loadedWishlist = try JSONDecoder().decode([BookModel].self, from: data)
            wishlistedBooks = loadedWishlist
            print("Wishlist loaded successfully: ", wishlistedBooks)
            return
//                .sorted { $0.title > $1.title}
        } catch {
            print("Failed to load entries: \(error)")
            wishlistedBooks = []
            return
        }
        
    }
    
    func isWishlisted(book: BookModel) -> Bool {
        wishlistedBooks.contains { $0.id == book.id}
    }

}
