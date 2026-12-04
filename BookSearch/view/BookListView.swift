//
//  BookListView.swift
//  BookSearch
//
//  Created by rahul v on 11/13/26.
//

import SwiftUI

struct BookListView: View {
    
    @State var searchTerm : String = ""
    @State private var hasSearched : Bool = false
    @EnvironmentObject var books : BooksViewModel
    @EnvironmentObject var authvm : AuthViewModel
    
    var body: some View {
        Text("Search")
            .font(.title2)
            .fontWeight(.bold)
        
        NavigationStack {
            VStack {
                TextField("Search by title or author", text: $searchTerm)
                    .textFieldStyle(.roundedBorder)
                    .onSubmit {
                        Task {
                            await books.fetchBooks(searchTerm: searchTerm)
                            hasSearched = true
                        }
                    }
                
                Button("Search") {
                    Task {
                        await books.fetchBooks(searchTerm: searchTerm)
                        hasSearched = true
                    }
                }
                .disabled(searchTerm.trimmingCharacters(in: .whitespaces).isEmpty)
                .buttonStyle(.borderedProminent)
                
//                Divider()
//                NavigationLink("Scan Quotes") {
//                    ScanView()
//                }
            }
            .padding()

            
            
            if books.isLoading {
                ProgressView()
            } else if let error = books.errorMsg {
                Text(error)
                    .foregroundStyle(.red)
                    .padding()
            }
                
                if hasSearched {
                    List {
                        Section("Matching Titles") {
                            ForEach(books.titleResults) { book in
                                NavigationLink {
                                    BookDetailView(book : book)
                                } label: {
                                    BookCardView(book : book)
                                }
                            }
                        }
                        
                        Section("Matching Authors") {
                            ForEach(books.authorResults) { book in
                                NavigationLink {
                                    BookDetailView(book : book)
                                } label: {
                                    BookCardView(book : book)
                                }
                            }
                        }
                        
                    }
                    .listStyle(.insetGrouped)
                }
            
            Spacer()
//            Button("Log out") {
//                authvm.logout()
//            }
//            .buttonStyle(.borderedProminent)
//            .frame(maxWidth: .infinity)

        }
        .navigationTitle("Book Search")
    }
}

#Preview {
    BookListView()
        .environmentObject(BooksViewModel())
}
