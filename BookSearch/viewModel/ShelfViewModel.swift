//
//  ShelfViewModel.swift
//  BookSearch
//
//  Created by rahul v on 12/2/26.
//

import Foundation
import Combine

class ShelfViewModel : ObservableObject {

    @Published var myBooks : [UserBookModel] = []
    @Published var booksLoading : Bool = false
    
    private let shelfKey = "myBook_entries"
    var bookAdded : Bool = false
    
    init() {
        loadMyBooks()
    }
    
    
    func addMyBook(book: BookModel) {
        let duplicateBook = myBooks.contains { $0.googleBookId == book.id}
        guard !duplicateBook else { return }
        
        let myBook = convertBook(book: book)
        myBooks.append(myBook)
        saveMyBooks()
    }
    
    
    func saveMyBooks () {
        do {
            let data = try JSONEncoder().encode(myBooks)
            UserDefaults.standard.set(data, forKey: shelfKey)
        } catch {
            print("Unable to save My Books")
        }
    }
    
    
    func deleteMyBook(book: UserBookModel) {
        myBooks.removeAll{ $0.id == book.id}
        saveMyBooks()
    }
    
    
    func loadMyBooks () {
        booksLoading = true
        defer { booksLoading = false}
        
        guard let data = UserDefaults.standard.data(forKey: shelfKey) else {
            myBooks = []
            return
        }
        
        do {
            let loadedBooks = try JSONDecoder().decode([UserBookModel].self, from: data)
            myBooks = loadedBooks
            print("Bookshelf loaded successfully")
            return
        } catch {
            print("Failed to load your Bookshelf: \(error)")
            myBooks = []
            return
        }
    }
    
   
    
     func convertBook(book: BookModel) -> UserBookModel {
        let smallThumb = book.volumeInfo.imageLinks?.smallThumbnail?.replacingOccurrences(of: "http://", with: "https://")
        
        let thumbnail = book.volumeInfo.imageLinks?.thumbnail?.replacingOccurrences(of: "http://", with: "https://")
        
        let myBook = UserBookModel (
            googleBookId: book.id,
            title: book.volumeInfo.title ?? "Untitled",
            authors: book.volumeInfo.authors ?? [],
            rating: book.volumeInfo.averageRating,
            ratingCount : book.volumeInfo.ratingsCount,
            categories: book.volumeInfo.categories,
            shelfImg: smallThumb,
            detailImg: thumbnail
            )
        
        return myBook
    }
    
    func isInBookshelf(book: UserBookModel) -> Bool {
        return myBooks.contains {$0.id == book.id}
    }
}
