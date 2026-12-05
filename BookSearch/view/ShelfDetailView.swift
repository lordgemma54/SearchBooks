//
//  ShelfDetailView.swift
//  BookSearch
//
//  Created by rahul v on 12/3/26.
//

import SwiftUI

struct ShelfDetailView: View {
    
    @Environment(\.dismiss) private var dismiss
    
    @EnvironmentObject private var shelf : ShelfViewModel
    @State private var showToast = false
    @State private var showDeleteAlert = false
    
    var userBook : UserBookModel
//    let onDelete: () -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 15) {
                AsyncImage (
                    url: URL(string: userBook.detailImg ?? "")) {
                        image in
                        image
                            .resizable()
                            .scaledToFit()
                    } placeholder : {
                        Image(systemName: "book.closed")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 100)
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: 250)
            
                Text(userBook.title)
                    .font(.title2)
                    .bold()
                HStack {
                    
                    Text(userBook.authors.joined(separator: ", "))
                        .font(.headline)
                        .foregroundStyle(.secondary)
                    
                    Spacer()
                    
                    Button(action: {
                        showDeleteAlert = true
//                        triggerToast()
                    }) {
                        Image(systemName: "minus")
                            .padding(6)
                            .foregroundStyle(.blue)
                    }
                    .font(.subheadline)
                }
                .alert("Delete My Book?",
                       isPresented: $showDeleteAlert) {
                    Button("Delete", role: .destructive) {
                        shelf.deleteMyBook(book: userBook)
                        dismiss()
                    }
                    Button("Cancel", role: .cancel) { }
                } message: {
                    Text("Are you sure you want to delete this book?")
                }
                
                Divider()
                
                Text("Categories: ").bold() + Text(userBook.categories?.joined(separator: ", ") ?? "Unknown")


//                -------- Feature to add --------
//                Text("Global Rating: ").bold() +
//                    Text(userBook.rating?.formatted(.number.precision(.fractionLength(1))) ?? "Unrated")

                if let rating = userBook.rating {
                    let fmtRating = rating.formatted(.number.precision(.fractionLength(1)))
                    
                    if let rtgCount = userBook.ratingCount {
                        Text("Global Rating: ").bold() + Text("\(fmtRating)/5 (\(rtgCount))")
                    } else {
                        Text("Global Rating: ").bold() + Text("\(fmtRating)/5")
                    }
                }
                
//                Text("User Rating: ").bold()
                
                Divider()
               
                NavigationStack {
                    VStack {
                        HStack {
                            Text("Quotes")
                                .bold()
                            Spacer()
                            NavigationLink("Go to Quotes") {
                                ScanView()
                            }
                        }
                        
                    }
                    
                    Divider()
                    
                    HStack {
                        Text("Notes")
                            .bold()
                        Spacer()
                        NavigationLink("Go to Notes") {
                            NotesView()
                        }
                    }
                }
                
            }
        }
        .padding()
    }
    
    
//    private func triggerToast() {
//        withAnimation(.spring(duration: 0.3)) {
//            showToast = true
//        }
//        
//        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
//            withAnimation(.easeOut(duration: 0.3)) {
//                showToast = false
//            }
//        }
//    }
}

//#Preview {
//    ShelfDetailView()
//        .environmentObject(ShelfViewModel())
//}
