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
    
    var bookAdded : Bool = false
    
    func addMyBook(myBook: UserBookModel) {
//        convert BookModel to UserBookModel?
        myBooks.append(myBook)
    }
}
