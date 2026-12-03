//
//  UserBookModel.swift
//  BookSearch
//
//  Created by rahul v on 12/1/26.
//

import Foundation

struct UserBookModel : Codable, Identifiable {
    var id : String
    let volumeInfo : VolumeInfo
    let imageLinks : ImageLinks?
    
/*    Why do these need to be optionals if every book must have a title
    and author at the minimum? How to handle this scenario
 */
    
    let title : String?
    let authors : [String]
    let rating : Double
    let categories : [String]?
    
    var quotes : [QuoteEntry] = []
    var notes : [NoteEntry] = []
    
}

