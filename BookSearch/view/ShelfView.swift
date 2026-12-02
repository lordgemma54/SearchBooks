//
//  ShelfView.swift
//  BookSearch
//
//  Created by rahul v on 12/2/26.
//

import SwiftUI

struct ShelfView: View {
    var body: some View {
        NavigationStack {
            NavigationLink("Search") {
                BookListView()
            }
            NavigationLink("Wishlist") {                
                WishlistView()
            }
        }
    }
}

#Preview {
    ShelfView()
}
