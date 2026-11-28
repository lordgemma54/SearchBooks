//
//  QuoteEntry.swift
//  BookSearch
//
//  Created by rahul v on 11/27/26.
//

import Foundation

struct QuoteEntry : Codable, Identifiable {
    let id : UUID
    let text : String
    let title : String?
    let author : String?
    let createdAt : Date
    
//    I wasnt sure of the syntax for passing in optionals so google was required here - specifically for title and author since those values are not required to create a QuoteCard - they are only needed for filtering
    init(id: UUID, text: String, title: String? = nil, author: String? = nil, createdAt: Date =  Date()) {
        self.id = id
        self.text = text
        self.title = title
        self.author = author
        self.createdAt = createdAt
    }
}
