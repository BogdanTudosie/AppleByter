//
//  SidebarView.swift
//  AppleByter
//
//  Created by Bogdan Tudosie on 14.11.2025.
//

import SwiftUI

struct SidebarView: View {
    @StateObject var viewModel: NotesViewModel
    var body: some View {
        Section("Fetched Data") {
            Button("Fetch Info") {
                viewModel.fetchDataFromService()
            }
            if let info = viewModel.fetchedInfo {
                Text(info)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }

        Section("Cats") {
            Button("Fetch Cat Image") {
                viewModel.fetchCatImage()
            }
            if let img = viewModel.catImage {
                Image(nsImage: img)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 200)
            }
        }
    }
}

struct SidebarView_Previews: PreviewProvider {
    static var previews: some View {
        SidebarView(viewModel: .previewModel)
    }
}
