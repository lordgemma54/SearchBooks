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
        Text("Wishlist")
            .font(.subheadline)
            .frame(maxWidth: .infinity)
            
        NavigationStack {
            if wishlist.isLoading {
                ProgressView()
            } else {
                ScrollView {
                    if !wishlist.wishlistedBooks.isEmpty {
                        ForEach(wishlist.wishlistedBooks) { book in
                            NavigationLink {
                                BookDetailView(book : book)
                            } label: {
                                BookCardView(book : book)
                            }
                            .buttonStyle(.plain)
                            
                            Divider()
                        }
                    } else {
                        Text("Your Wishlist is empty")
                            .foregroundStyle(.secondary)
                            .padding(.top, 40)
                    }
                    
                }
                .padding()
            }
        }
//        .onAppear {
//            wishlist.loadWishlist()
//        }
    }
}

#Preview {
    WishlistView()
        .environmentObject(WishlistViewModel())
}
