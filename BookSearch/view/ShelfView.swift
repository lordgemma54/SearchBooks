//
//  ShelfView.swift
//  BookSearch
//
//  Created by rahul v on 12/2/26.
//

import SwiftUI

struct ShelfView: View {
    
    @EnvironmentObject var shelf : ShelfViewModel
    
    let cols = [
        GridItem(.adaptive(minimum: 100), spacing: 12)
    ]
    
    var body: some View {
        NavigationStack {
            NavigationLink("Search") {
                BookListView()
            }
            NavigationLink("Wishlist") {                
                WishlistView()
            }
            
            NavigationStack {
                ScrollView {
                    LazyVGrid(columns: cols, spacing: 20) {
                        ForEach(shelf.myBooks) { book in
                            NavigationLink(destination: ShelfDetailView(userBook: book)) {
                                BookshelfThumbnail(imageUrl: book.shelfImg, title: book.title)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding()
                }
                .navigationTitle("My Books")
            }
        }
    }
}


struct BookshelfThumbnail : View {
    let imageUrl : String?
    let title : String?
    
    var body: some View {
        Group {
            if let urlString = imageUrl, let url = URL(string: urlString) {
                AsyncImage(url: url) { phase in
                    switch phase {
                    case .success( let image):
                        image
                            .resizable()
                            .scaledToFill()
                    case .failure:
                        placeholderCover
                    case .empty:
                        ProgressView()
                    @unknown default:
                        placeholderCover
                    }
                }
            } else {
                placeholderCover
            }
        }
        .frame(width: 100, height: 150)
        .clipShape(RoundedRectangle(cornerRadius: 8))
        .shadow(radius: 3)
    }
    
    private var placeholderCover : some View {
        ZStack {
            Color.gray.opacity(0.2)
            VStack(spacing: 6) {
                Image(systemName: "book.closed")
                    .font(.title2)
                Text(title ?? "No Title")
                    .font(.caption2)
                    .lineLimit(2)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 4)
            }
            .foregroundStyle(.secondary)
        }
    }
}

#Preview {
    ShelfView()
        .environmentObject(ShelfViewModel())
}
