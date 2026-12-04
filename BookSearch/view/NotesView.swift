//
//  NotesView.swift
//  BookSearch
//
//  Created by rahul v on 12/4/26.
//

import SwiftUI

struct NotesView: View {
    
    @StateObject private var notesVM = NoteViewModel()
//    @StateObject private var authvm = AuthViewModel()
    
    var body: some View {
        Text("Notes")
        
        NavigationStack {
            Group {
                if notesVM.isLoading {
                    ProgressView()
                } else {
                    ScrollView {
                        VStack(alignment: .leading, spacing: 10){
                            headerSection
                            editorSection
                            entriesSection
                        }
                        .padding(16)
                    }
                }
            }
            .task {
                notesVM.loadNotes()
            }
        }
    }
    
    private var headerSection: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Enter a note")
                .font(.title)
                .fontWeight(.semibold)
                .frame(maxWidth: .infinity)
        }
    }
    
    private var editorSection: some View {
        VStack {
            TextEditor(text: $notesVM.draftText)
                .frame(minHeight: 85)
                .padding(8)
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(Color(.separator), lineWidth: 1)
                )
                .overlay(alignment: .topLeading) {
                    if notesVM.draftText.isEmpty {
                        Text("Enter a note")
                            .foregroundStyle(.secondary)
                            .padding(.horizontal, 14)
                            .padding(.vertical, 14)
                            .allowsHitTesting(false)
                    }
                }
            
//            ------------ title and author section ------------
            TextField("Title", text: $notesVM.title)
                .padding(8)
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(Color(.separator), lineWidth: 1)
                )
            
            TextField("Author", text: $notesVM.author)
                .padding(8)
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(Color(.separator), lineWidth: 1)
                )
//            ------------ title and author section ------------
            
            Button {
                notesVM.addNote()
            } label: {
                Label("Save Note", systemImage: "square.and.arrow.down")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
        }
    }
    
    private var entriesSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Divider()
            Text("Saved Notes")
                .font(.title)
                .fontWeight(.semibold)
                .frame(maxWidth: .infinity)
            
            Divider()
            
            HStack() {
                Text("Sort by")
                    .fontWeight(.semibold)
//                Divider()
                
                Button {
                    withAnimation {
                        notesVM.sortByDate()
                    }
                } label: {
                    HStack(spacing: 4) {
                        Text(notesVM.sortType == .date && notesVM.isAscending ? "Oldest" : "Newest")
                        if notesVM.sortType == .date {
                            Image(systemName: notesVM.isAscending ? "chevron.up" : "chevron.down")
                        }
                    }
                }
                .tint(notesVM.sortType == .date ? .accentColor : .secondary)
                
                Divider() // ------------------------
                
                Button {
                    withAnimation {
                        notesVM.sortByTitle()
                    }
                } label: {
                    HStack(spacing: 4) {
                        Text("Title")
                        if notesVM.sortType == .title {
                            Image(systemName: notesVM.isAscending ? "chevron.up" : "chevron.down")
                        }
                    }
                }
                .tint(notesVM.sortType == .title ? .accentColor : .secondary)
                
                Divider() // ------------------------
               
                Button {
                    withAnimation {
                        notesVM.sortByAuthor()
                    }
                } label: {
                    HStack(spacing: 4) {
                        Text("Author")
                        if notesVM.sortType == .author {
                            Image(systemName: notesVM.isAscending ? "chevron.up" : "chevron.down")
                        }
                    }
                }
                .tint(notesVM.sortType == .author ? .accentColor : .secondary)
            }
            .frame(maxWidth: .infinity)
            .padding(.horizontal)
            
            NavigationStack {
                if notesVM.notes.isEmpty {
                    Text("No saved notes")
                        .frame(maxWidth: .infinity)
                        .foregroundStyle(.secondary)
                        .padding(18)
                        .background(
                            RoundedRectangle(cornerRadius: 14)
                                .fill(Color(.secondarySystemBackground)))
                } else {
                    ForEach(notesVM.notes) {note in
                        NavigationLink {
                            NoteDetailView(note: note)
                        } label: {
                            NoteCardView(note: note) {
                                notesVM.deleteNote(note)
                            } onEdit: {
                                notesVM.editNote(note)
                            }
                            
                        }
                        }
                    }
                }
            .buttonStyle(.plain)
            
//            Spacer()
//            Button("Log out") {
//                authvm.logout()
//            }
//            .buttonStyle(.borderedProminent)
//            .frame(maxWidth: .infinity)

            }
        }
        
    }
    

//#Preview {
//    NotesView()
//}
