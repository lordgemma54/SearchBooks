//
//  ShelfView.swift
//  BookSearch
//
//  Created by rahul v on 12/2/26.
//

import SwiftUI

struct ShelfView: View {
    
    @EnvironmentObject var shelf : ShelfViewModel
    @EnvironmentObject var authvm : AuthViewModel
    
    let cols = [
        GridItem(.adaptive(minimum: 100), spacing: 12)
    ]
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                VStack(spacing: 12) {
                    HStack(spacing: 20){
                        NavigationLink("Search") {
                            BookListView()
                        }
                        NavigationLink("Wishlist") {
                            WishlistView()
                        }
                        NavigationLink("Quotes") {
                            ScanView()
                        }
                        NavigationLink("Notes") {
                            NotesView()
                        }
                    }
                    .padding(.top, 8)
                    
                    Text("My Books")
                        .font(.title2.bold())
                    
                    Divider()
                }
                
                ScrollView {
                    LazyVGrid(columns: cols, spacing: 20) {
                        ForEach(shelf.myBooks) { myBook in
                            NavigationLink(destination: ShelfDetailView(userBook: myBook)) {
                                BookshelfThumbnail(imageUrl: myBook.shelfImg, title: myBook.title)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding()
                }
                .clipped()
                
                VStack(spacing: 0) {
                    Button("Log out") {
                        authvm.logout()
                    }
                    .buttonStyle(.borderedProminent)
                    .padding(.top, 4)
                    .padding(.bottom, 4)
                }
            }
            .frame(maxWidth: .infinity)
            .background(.background)
               
            }
        }
        
               
            
    }


// The sections below required plenty of googling because the small thumbnail images that the user should see in the shelf view were simply not loading despite the code being 'logically' correct. Searching revealed a well known bug relating to the loading of images inside a LazyVGrid so I had to load the image separately and caches it.

struct BookshelfThumbnail : View {
    let imageUrl : String?
    let title : String?
    
    @State private var loadedImg: UIImage?
    @State private var isLoading = false
    
    var body: some View {
        Group {
            if let loadedImg {
                Image(uiImage: loadedImg)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 100, height: 150)
                    .clipped()
            } else if isLoading {
                ProgressView()
            } else {
                placeholderCover
            }
        }
        .frame(width: 100, height: 150)
        .clipShape(RoundedRectangle(cornerRadius: 8))
        .shadow(radius: 3)
        .task(id: imageUrl) {
            await loadImage()
        }
    }
    
    private func loadImage() async {
        guard let urlString = imageUrl,
              let url = URL(string: urlString),
              loadedImg == nil else { return }
        
        isLoading = true
        defer { isLoading = false }
        
        do {
            var request = URLRequest(url: url)
            request.setValue("Mozilla/5.0", forHTTPHeaderField: "User-Agent")
            
            let (data, _) = try await URLSession.shared.data(for: request)
            if let uiImage = UIImage(data: data) {
                self.loadedImg = uiImage
            }
            
        } catch {
            if (error as? URLError)?.code != .cancelled {
                print("image failed for \(title ?? "Uknown"): \(error.localizedDescription)")
            }
        }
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
