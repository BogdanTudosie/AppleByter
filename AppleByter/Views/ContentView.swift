//
//  ContentView.swift
//  AppleByter
//
//  Created by Bogdan Tudosie on 13.11.2025.
//

import SwiftUI
import Foundation

struct ContentView: View {
    @StateObject private var vm = NotesViewModel()
    var body: some View {
        NavigationSplitView {
            SidebarView(viewModel: vm)
        } detail: {
            NotesView(vm: vm)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
