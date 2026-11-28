//
//  ScanView.swift
//  BookSearch
//
//  Created by rahul v on 11/27/26.
//

import SwiftUI
import PhotosUI

struct ScanView: View {
    
    @StateObject private var viewModel = QuoteViewModel()
    @State private var selectedPhoto : PhotosPickerItem?
    
    
    var body: some View {
        NavigationStack {
            Group {
//                Text("Quote Scanner")
//                    .font(.title)
//                    .fontWeight(.bold)
                
                if viewModel.isLoading {
                    ProgressView()
                } else {
                    ScrollView {
                        VStack(alignment: .leading, spacing: 10) {
                            headerSection
                            editorSection
                            actionSection
                            entriesSection
                        }
                        .padding(16)
                    }
                }
            }
//            .navigationTitle("Quote Scanner")
//            .frame(maxWidth: .infinity)
            .task {
                viewModel.loadEntries()
            }
            .alert(
                "Quote Scanner",
                isPresented: Binding(
                    get: { viewModel.errMsg != nil},
                    set: {if !$0 {viewModel.errMsg = nil }}
                )
            ) {
                Button ("OK", role: .cancel) {
                    viewModel.errMsg = nil
                }
            } message: {
                Text(viewModel.errMsg ?? "")
            }
            .onChange(of: selectedPhoto) {_, newItem in
                guard let newItem else { return }
                
                Task {
                    await loadImageFromPhoto(newItem)
                    selectedPhoto = nil
                }
                
            }
        }
    }
    
    private var headerSection: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Enter or select a quote")
                .font(.title)
                .fontWeight(.bold)
                .frame(maxWidth: .infinity)
        }
    }
    
    
    private var editorSection: some View {
        VStack {
            TextEditor(text: $viewModel.draftText)
                .frame(minHeight: 85)
                .padding(8)
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(Color(.separator), lineWidth: 1)
                )
                .overlay(alignment: .topLeading) {
                    if viewModel.draftText.isEmpty {
                        Text("Enter a quote or extract text from an image")
                            .foregroundStyle(.secondary)
                            .padding(.horizontal, 14)
                            .padding(.vertical, 14)
                            .allowsHitTesting(false)
                    }
                }
            
//            ------------ title and author section ------------
            TextField("Title", text: $viewModel.title)
                .textFieldStyle(.roundedBorder) // add nicer rounded border here
            
            TextField("Author", text: $viewModel.author)
                .textFieldStyle(.roundedBorder)
//            ------------ title and author section ------------
        }
   
    }
    
    
    private var actionSection: some View {
        VStack(spacing: 12) {
            if viewModel.isScanning {
                ProgressView()
                    .frame(maxWidth: .infinity)
            }
            
            HStack {
                PhotosPicker(
                    selection: $selectedPhoto,
                    matching: .images,
                    photoLibrary: .shared()
                ) {
                    Label("Gallery", systemImage: "photo.on.rectangle")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)
                .disabled(viewModel.isScanning)
                
                Button {
                    viewModel.addEntry()
                } label: {
                    Label("Save Entry", systemImage: "square.and.arrow.down")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .disabled(viewModel.isScanning)
            }
        }
    }
    
    
    private var entriesSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Saved Quotes")
                .font(.headline)
                .frame(maxWidth: .infinity)
            
            Divider()
            
            HStack() {
                Text("Sort by")
                
//                Spacer() // ------------------------
                
                Button {
                    withAnimation {
                        viewModel.sortByDate()
                    }
                } label: {
//                    Label("Date", systemImage: "clock")
                    HStack(spacing: 4) {
                        Text(viewModel.sortType == .date && viewModel.isAscending ? "Oldest" : "Newest")
                        if viewModel.sortType == .date {
                            Image(systemName: viewModel.isAscending ? "chevron.up" : "chevron.down")
                        }
                    }
                }
                .buttonStyle(.bordered)
                .tint(viewModel.sortType == .title ? .accentColor : .secondary)
                .font(.caption)
                
//                Divider() // ------------------------
                
                Button {
                    withAnimation {
                        viewModel.sortByTitle()
                    }
                } label: {
//                    Label("Title", systemImage: "book")
                    HStack(spacing: 4) {
                        Text("Title")
                        if viewModel.sortType == .title {
                            Image(systemName: viewModel.isAscending ? "chevron.up" : "chevron.down")
                        }
                    }
                }
                .buttonStyle(.bordered)
                .tint(viewModel.sortType == .title ? .accentColor : .secondary)
                .font(.caption)
                
                Divider() // ------------------------
               
                Button {
                    withAnimation {
                        viewModel.sortByAuthor()
                    }
                } label: {
//                    Label("Author", systemImage: "person")
                    HStack(spacing: 4) {
                        Text("Author")
                        if viewModel.sortType == .author {
                            Image(systemName: viewModel.isAscending ? "chevron.up" : "chevron.down")
                        }
                    }
                }
                .buttonStyle(.bordered)
                .tint(viewModel.sortType == .title ? .accentColor : .secondary)
                .font(.caption)
                
                
            }
            .frame(maxWidth: .infinity)
            .padding(.horizontal)
            
            if viewModel.entries.isEmpty {
                Text("No saved quotes")
                    .frame(maxWidth: .infinity)
                    .foregroundStyle(.secondary)
                    .padding(18)
                    .background(
                        RoundedRectangle(cornerRadius: 14)
                            .fill(Color(.secondarySystemBackground)))
            } else {
                ForEach(viewModel.entries) {entry in
                    QuoteCardView(entry: entry) {
                        viewModel.deleteEntry(entry)
                    } onEdit: {
                        viewModel.editEntry(entry)
                    }
                }
            }
        }
        
    }
    
    
    private func loadImageFromPhoto(_ item: PhotosPickerItem) async {
        do {
            guard let data = try await item.loadTransferable(type: Data.self), let image = UIImage(data: data) else {
                viewModel.errMsg = "Unable to load the selected image"
                return
            }
            await viewModel.recognizeText(from: image)
        } catch {
            viewModel.errMsg = "Unable to read the selected iamge"
        }
    }
}


//private var

#Preview {
    ScanView()
}
