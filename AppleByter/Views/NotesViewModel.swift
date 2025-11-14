//
//  NotesViewModel.swift
//  AppleByter
//
//  Created by Bogdan Tudosie on 14.11.2025.
//

import Foundation
import AppKit   // Needed for NSImage
import SwiftUI
import Combine

class NotesViewModel: ObservableObject {
    @Published var categories: [String] = [
        "Swift",
        "Git",
        "Objective-C",
        "Combine",
        "Architecture"
    ]
    
    @Published var selectedCategory: String? = nil
    @Published var currentNote: String = ""
    @Published var fetchedInfo: String? = nil
    @Published var catImage: NSImage? = nil
    
    init() {}
    
    // Preview initializer
    init(categories: [String],
         selectedCategory: String? = nil,
         currentNote: String,
         fetchedInfo: String? = nil,
         catImage: NSImage? = nil) {
        self.categories = categories
        self.selectedCategory = selectedCategory
        self.currentNote = currentNote
        self.fetchedInfo = fetchedInfo
        self.catImage = catImage
    }
    
    func fetchDataFromService() {
        DispatchQueue.global(qos: .background).async {
            if let result = APIService.fetchInfo() {
                DispatchQueue.main.async {
                    self.fetchedInfo = result
                }
            }
        }
    }
    
    func fetchCatImage() {
        // Do network request off the main thread
        DispatchQueue.global(qos: .background).async {
            if let data = APIService.fetchCatImageData(),
               let img = NSImage(data: data) {
                
                // Update UI on main thread
                DispatchQueue.main.async {
                    self.catImage = img
                }
            }
        }
    }
    
    
    // MARK: - Save / Load Notes (optional future step)
    // Here you could add persistence later:
    // - loadNoteForCategory()
    // - saveNoteForCategory()
}

extension NotesViewModel {
    static var previewModel: NotesViewModel {
        NotesViewModel(
            categories: ["Swift", "Git", "Objective-C", "Combine"],
            selectedCategory: "Swift",
            currentNote: "This is a preview note",
            fetchedInfo: "Sample fetched info",
            catImage: NSImage(systemSymbolName: "cat",
                              accessibilityDescription: nil)
        )
    }
}

