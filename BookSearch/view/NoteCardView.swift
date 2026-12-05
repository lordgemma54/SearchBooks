//
//  NoteCardView.swift
//  BookSearch
//
//  Created by rahul v on 12/1/26.
//

import SwiftUI

struct NoteCardView: View {
    @State private var showDeleteAlert = false

    
    let note: NoteEntry
    let onDelete: () -> Void
    let onEdit: () -> Void
    
    private var formattedDate: String {
        note.createdAt.formatted(date: .abbreviated, time: .shortened)
    }
    
    
    var body: some View {
        
        VStack(alignment: .leading, spacing: 8) {
            Text(formattedDate)
                .font(.caption)
                .foregroundStyle(.secondary)
                .padding(2)
            
            Text(note.text)
                .font(.body)
                .fontWeight(.semibold)
                .lineLimit(1)
                .truncationMode(.tail)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            Spacer(minLength: 0)
            
            HStack(alignment: .bottom) {
                VStack(alignment: .leading, spacing: 2) {
                    if let title = note.title, !title.isEmpty{
                        Text("Title: ")
                            .font(.subheadline)
                            .fontWeight(.semibold) +
                        Text(title)
                            .font(.subheadline)
                    }
                    
                    if let author = note.author, !author.isEmpty {
                        Text("Author: ")
                            .font(.subheadline)
                            .fontWeight(.semibold) +
                        Text(author)
                            .font(.subheadline)
                    }
                }
                
                Spacer()
                
                HStack {
                    Button(action: onEdit) {
                        Image(systemName: "square.and.pencil")
                    }
                    .font(.subheadline)
                    
                    Divider()
                    
                    Button(role: .destructive) {
                        showDeleteAlert = true
                    } label: {
                        Image(systemName: "trash")
                    }
                    .font(.subheadline)
                }
                .alert("Delete Note?",
                       isPresented: $showDeleteAlert) {
                    Button("Delete", role: .destructive) {
                        onDelete()
                    }
                    Button("Cancel", role: .cancel) {}
                } message: {
                    Text("Are you sure you want to delete this note?")
                }
            }
        }
        .frame(height: 110)
        .padding(8)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .contentShape(Rectangle())
    }
}

//#Preview {
//    NoteCardView()
//}
