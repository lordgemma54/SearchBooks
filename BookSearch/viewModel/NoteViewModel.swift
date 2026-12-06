//
//  NoteViewModel.swift
//  BookSearch
//
//  Created by rahul v on 12/4/26.
//

import Foundation
import Combine
import FirebaseAuth


class NoteViewModel : ObservableObject {
//    private let notesKey = "note_entries"
    private var notesKey : String? {
        guard let uid = Auth.auth().currentUser?.uid else {return nil}
        return "\(uid)_notes"
    }
    
    @Published var notes : [NoteEntry] = []
    @Published var draftText : String = ""
    @Published var isLoading : Bool = false
    @Published var errMsg : String?
    @Published var title : String = ""
    @Published var author : String = ""
    @Published var sortType: SortOption = .date
    @Published var isAscending: Bool = false
    
    func saveNotes(_ notes: [NoteEntry]) {
        guard let key = notesKey else { return }
        
        do {
            let data = try JSONEncoder().encode(notes)
            UserDefaults.standard.set(data, forKey: key)
        } catch {
            print("Could not save note")
        }
    }
    
    func loadNotes () {
        isLoading = true
        defer { isLoading = false}
        
        guard let key = notesKey, let data = UserDefaults.standard.data(forKey: key) else { return }
        
        do {
            let notes = try JSONDecoder().decode([NoteEntry].self, from: data)
            self.notes = notes.sorted { $0.createdAt > $1.createdAt}
        } catch {
            print("Failed to load notes: \(error)")
            self.notes = []
        }
    }
    
    
    func addNote() {
        let cleanedText = draftText.trimmingCharacters(in: .whitespacesAndNewlines)
        
        let cleanedTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)
        let cleanedAuthor = author.trimmingCharacters(in: .whitespacesAndNewlines)
        
        guard !cleanedText.isEmpty else {
            errMsg = "Write a note before saving"
            return
        }
        
        let note = NoteEntry(id: UUID(), text: cleanedText, title: cleanedTitle.isEmpty ? nil : cleanedTitle, author: cleanedAuthor.isEmpty ? nil : cleanedAuthor)
        
        notes.insert(note, at: 0)
        draftText = ""
        title = ""
        author = ""
        errMsg = nil
        saveNotes(notes)
    }
    
    func deleteNote(_ note: NoteEntry) {
        notes.removeAll { $0.id == note.id}
        saveNotes(notes)
    }
    
    func editNote(_ note: NoteEntry) {
        draftText = note.text
        title = note.title ?? ""
        author = note.author ?? ""
        notes.removeAll { $0.id == note.id}
        
    }
    
    func sortByTitle() {
        if sortType == .title {
            isAscending.toggle()
        } else {
            sortType = .title
            isAscending = true
        }
        applySort()
    }
    
    func sortByAuthor() {
        if sortType == .author {
            isAscending.toggle()
        } else {
            sortType = .author
            isAscending = true
        }
        applySort()
    }
    
    func sortByDate() {
        if sortType == .date {
            isAscending.toggle()
        } else {
            sortType = .date
            isAscending = true
        }
        applySort()
    }
    
    private func applySort() {
        notes.sort { first, second in
            switch sortType {
            case .title:
                switch (first.title,  second.title) {
                case let (t1?, t2?):
                    let result = t1.localizedCaseInsensitiveCompare(t2)
                    return isAscending ? (result == .orderedAscending) : (result == .orderedDescending)
                case (_?, nil):
                    return true
                case (nil, _?):
                    return false
                case (nil, nil):
                    return false
                }
                
            case .author:
                switch (first.author, second.author) {
                case let (a1?, a2?):
                    let result = a1.localizedCaseInsensitiveCompare(a2)
                    return isAscending ? (result == .orderedAscending) : (result == .orderedDescending)
                case(_?, nil):
                    return true
                case(nil, _?):
                    return false
                case(nil, nil):
                    return false
                }
                
            case .date:
                return isAscending ? (first.createdAt < second.createdAt) : (first.createdAt > second.createdAt)
                
            }
        }
    }
}
