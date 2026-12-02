//
//  WishlistView.swift
//  BookSearch
//
//  Created by rahul v on 12/2/26.
//

import SwiftUI

struct WishlistView: View {
    
    @EnvironmentObject var wishlist : WishlistViewModel
    
    var body: some View {
        ForEach(wishlist.wishlistedBooks) { book in
            BookCardView(book: book)
        }
    }
}

#Preview {
    WishlistView()
        .environmentObject(WishlistViewModel())
}
