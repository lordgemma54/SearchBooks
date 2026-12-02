//
//  WishlistViewModel.swift
//  BookSearch
//
//  Created by rahul v on 12/2/26.
//

import SwiftUI
import Foundation
import Combine

class WishlistViewModel : ObservableObject {
    
    @Published var wishlistedBooks : [BookModel] = []
    @Published var isLoading : Bool = false
    
    private let wishlistKey = "wishlist_entries"
//    var isWishlisted = false
    
    // only add non duplicates
    func addToWishlist (book : BookModel) {
        wishlistedBooks.append(book)
        
        do {
            let data = try JSONEncoder().encode(wishlistedBooks)
            UserDefaults.standard.set(data, forKey: wishlistKey)
        } catch {
            print("could not save to wishlist")
        }
    }
    
    
    func loadWishlist() {
        isLoading = true
        defer { isLoading = false }
        
        guard let data = UserDefaults.standard.data(forKey: wishlistKey) else {
            wishlistedBooks = []
            return
        }
        
        do {
            let loadedWishlist = try JSONDecoder().decode([BookModel].self, from: data)
            wishlistedBooks = loadedWishlist
            print("wishlist loaded successfully: ", wishlistedBooks)
            return
//                .sorted { $0.title > $1.title}
        } catch {
            print("failed to load entries: \(error)")
            wishlistedBooks = []
            return
        }
        
    }
    func isWishlisted(book: BookModel) -> Bool {
        wishlistedBooks.contains { $0.id == book.id}
    }
    
    
    func deleteFromWishlist() {
        
    }
}
