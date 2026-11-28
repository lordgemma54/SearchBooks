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

@MainActor
final class QuoteViewModel : ObservableObject {
    
    @Published var entries : [QuoteEntry] = []
    @Published var draftText : String = ""
    @Published var isLoading : Bool = false
    @Published var isScanning : Bool = false
    @Published var errMsg : String?
    @Published var title : String = ""
    @Published var author : String = ""
    
    private let storage = QuoteStorage()
    private let textReader = TextRecognitionService()
 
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
    
}
