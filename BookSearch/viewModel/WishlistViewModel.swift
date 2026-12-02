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
    
    var isWishlisted = false
    
    func addToWishlist (book : BookModel) {
        wishlistedBooks.append(book)
    }
    
//    func toggleWishlistedBook(book: BookModel) {
//       
//    }
}
