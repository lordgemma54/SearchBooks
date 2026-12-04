//
//  QuoteCardView.swift
//  BookSearch
//
//  Created by rahul v on 11/27/26.
//

import SwiftUI

struct QuoteCardView : View {
    
    let entry: QuoteEntry
    let onDelete: () -> Void
    let onEdit: () -> Void
    
    private var formattedDate: String {
        entry.createdAt.formatted(date: .abbreviated, time: .shortened)
    }
    
    
    var body: some View {

        VStack(alignment: .leading, spacing: 8) {
            Text(formattedDate)
                .font(.caption)
                .foregroundStyle(.secondary)
                .padding(.top, 2)
            
            Text(entry.text)
                .font(.body)
                .fontWeight(.semibold)
                .lineLimit(1)
                .truncationMode(.tail)
                .frame(maxWidth: .infinity, alignment: .leading)
                
            Spacer(minLength: 0)
            
            HStack(alignment: .bottom) {
                VStack(alignment: .leading, spacing: 2) {
//                    ------------ title and author section ------------
                             if let title = entry.title, !title.isEmpty{
                                 Text("Title: ")
                                     .font(.subheadline)
                                     .fontWeight(.semibold) +
                                 Text(title)
                                     .font(.subheadline)
                             }
                             
                             if let author = entry.author, !author.isEmpty {
                                 Text("Author: ")
                                     .font(.subheadline)
                                     .fontWeight(.semibold) +
                                 Text(author)
                                     .font(.subheadline)
                             }
                             
//            ------------ title and author section ------------
                }
                Spacer()
                
                HStack {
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
        }
        .frame(height: 110)
        .padding(8)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .contentShape(Rectangle())
//        .padding(14)
//        .background(
//            RoundedRectangle(cornerRadius: 14)
//                .fill(Color(.secondarySystemBackground))
//        )
    }
}
