//
//  NoteDetailView.swift
//  BookSearch
//
//  Created by rahul v on 12/4/26.
//

import SwiftUI

struct NoteDetailView: View {
    
    var note : NoteEntry
    
    var body: some View {
        
        var formattedDate: String {
            note.createdAt.formatted(date: .abbreviated, time: .shortened)
        }
        
        VStack(alignment: .leading) {
            
            Text(formattedDate)
                .font(.caption)
                .foregroundStyle(.secondary)
                .padding(.bottom, 6)
            
           
                
            Text(note.text)
                .padding(.bottom, 6)
            
            Divider()
            
            Text("Title: ").bold() + Text(note.title ?? "None")

            Text("Author: ").bold() + Text(note.author ?? "None")
            
            Spacer()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(14)
        
    }
}

//#Preview {
//    NoteDetailView()
//}
