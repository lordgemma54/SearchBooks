//
//  QuoteViewModel.swift
//  BookSearch
//
//  Created by rahul v on 11/27/26.
//

import Foundation
import PhotosUI
import SwiftUI
import Combine

enum SortOption {
    case date, title, author
}

@MainActor
final class QuoteViewModel : ObservableObject {
    
    @Published var entries : [QuoteEntry] = []
    @Published var draftText : String = ""
    @Published var isLoading : Bool = false
    @Published var isScanning : Bool = false
    @Published var errMsg : String?
    @Published var title : String = ""
    @Published var author : String = ""
    
    @Published var sortType: SortOption = .date
    @Published var isAscending: Bool = false
    
    private let storage = QuoteStorage()
    private let textReader = TextRecognitionService()
 
    init() {
        loadEntries()
    }

    func loadEntries() {
        isLoading = true
        entries = storage.loadEntries()
        isLoading = false
    }
    
    
    func addEntry() {
        let cleanedText = draftText.trimmingCharacters(in: .whitespacesAndNewlines)
        
        
        let cleanedTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)
        let cleanedAuthor = author.trimmingCharacters(in: .whitespacesAndNewlines)
        
        guard !cleanedText.isEmpty else {
            errMsg = "Write or scan text before saving"
            return
        }
        
        let entry = QuoteEntry(id: UUID(), text: cleanedText, title: cleanedTitle.isEmpty ? nil : cleanedTitle, author: cleanedAuthor.isEmpty ? nil : cleanedAuthor)
        entries.insert(entry, at: 0)
        draftText = ""
        title = ""
        author = ""
        errMsg = nil
        storage.saveEntries(entries)
        }
    
    
    func deleteEntry(_ entry: QuoteEntry) {
        entries.removeAll { $0.id == entry.id }
        storage.saveEntries(entries)
        }
    
    
    func editEntry(_ entry: QuoteEntry) {
        draftText = entry.text
        title = entry.title ?? ""
        author = entry.author ?? ""
        entries.removeAll { $0.id == entry.id }
        }
    
    
    func recognizeText(from image: UIImage) async {
        isScanning = true
        errMsg = nil
        
        do {
            let text = try await textReader.recognizeText(from: image)
            let cleanedText = text.trimmingCharacters(in: .whitespacesAndNewlines)
            
            if cleanedText.isEmpty {
                errMsg = "No text was found in this image"
            } else {
                draftText = cleanedText
            }
        } catch {
            errMsg = "Text scan failed: \(error.localizedDescription)"
        }
        
        isScanning = false
        }
    
//   I had a simpler sorting functionality here but needed a more robust feature that allowed for ascending and descending toggling -  I had to google some of the syntax used here (specifically in the switch statement below)
    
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
        entries.sort { first, second in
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
