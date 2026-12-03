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
    
//    var book : BookModel? = nil
    var bookAdded : Bool = false
    
    func addMyBook(book: BookModel) {
        let myBook = convertBook(book: book)
        myBooks.append(myBook)
    }
    
    
    private func convertBook(book: BookModel) -> UserBookModel {
        let smallThumb = book.volumeInfo.imageLinks?.smallThumbnail?.replacingOccurrences(of: "http://", with: "https://")
        
        let thumbnail = book.volumeInfo.imageLinks?.smallThumbnail?.replacingOccurrences(of: "http://", with: "https://")
        
        let myBook = UserBookModel (
            title: book.volumeInfo.title ?? "Untitled",
            authors: book.volumeInfo.authors ?? [],
            rating: book.volumeInfo.averageRating,
            categories: book.volumeInfo.categories,
            shelfImg: smallThumb,
            detailImg: thumbnail
            )
        
        return myBook
    }
}
