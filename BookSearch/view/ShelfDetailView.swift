//
//  ShelfDetailView.swift
//  BookSearch
//
//  Created by rahul v on 12/3/26.
//

import SwiftUI

struct ShelfDetailView: View {
    
    var userBook : UserBookModel
    @EnvironmentObject private var shelf : ShelfViewModel
    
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
                
                Text(userBook.authors.joined(separator: ", "))
                    .font(.headline)
                    .foregroundStyle(.secondary)
                
                Divider()
                
                Text("Categories: ").bold() + Text(userBook.categories?.joined(separator: ", ") ?? "Unknown")
                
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
}

//#Preview {
//    ShelfDetailView()
//        .environmentObject(ShelfViewModel())
//}
