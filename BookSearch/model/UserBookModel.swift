//
//  UserBookModel.swift
//  BookSearch
//
//  Created by rahul v on 12/1/26.
//

import Foundation

struct UserBookModel : Codable, Identifiable {
    var id = UUID()
//    let volumeInfo : VolumeInfo
//    let imageLinks : ImageLinks?
    
/*    Why do these need to be optionals if every book must have a title
    and author at the minimum? How to handle this scenario
 */
    
    let title : String
    let authors : [String]
    let rating : Double?
    var ratingCount : Int?
    let categories : [String]?
    let shelfImg : String?
    var detailImg : String?
    
    
    var quotes : [QuoteEntry] = []
    var notes : [NoteEntry] = []
    
}

