//
//  NoteCardView.swift
//  BookSearch
//
//  Created by rahul v on 12/1/26.
//

import SwiftUI

struct NoteCardView: View {
    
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
            
            Text(note.text)
                .font(.body)
                .fontWeight(.semibold)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                .mask(
                    LinearGradient(
                        stops: [
                            .init(color: .black, location: 0.0),
                            .init(color: .black, location: 0.65),
                            .init(color: .black, location: 1.0)
                        ],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
            
            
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
            
            HStack {
                Spacer()
                
                Button(action: onEdit) {
                    Label("", systemImage: "square.and.pencil")
                }
                .font(.subheadline)
                
                Button(role: .destructive, action: onDelete) {
                    Label("", systemImage: "trash")
                }
                .font(.subheadline)
            }
        }
        .padding()
        .frame(height: 150)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .contentShape(Rectangle())
    }
}

//#Preview {
//    NoteCardView()
//}
