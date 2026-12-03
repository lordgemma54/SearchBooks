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
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
    }
}

//#Preview {
//    ShelfDetailView()
//        .environmentObject(ShelfViewModel())
//}
