//
//  NotesView.swift
//  AppleByter
//
//  Created by Bogdan Tudosie on 14.11.2025.
//

import SwiftUI

struct NotesView: View {
    @ObservedObject var vm: NotesViewModel
    var body: some View {
        VStack(alignment: .leading) {
            if let category = vm.selectedCategory {
                Text("Notes in \(category)")
                    .font(.title)
                    .padding(.bottom)
                
                TextEditor(text: $vm.currentNote)
                    .font(.body)
                    .padding()
            } else {
                Text("Select a category from the sidebar")
                    .font(.title2)
                    .foregroundColor(.secondary)
            }
        }
        .padding()
    }
}
