//
//  CharacterDetailView.swift
//  Rick and Morty Search
//
//  Created by Keli'i Martin on 12/22/25.
//

import SwiftUI

struct CharacterDetailView: View {
    
    @ObservedObject var viewModel: CharacterDetailViewModel

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                CharacterImageView(imageURLString: viewModel.image)
                    .frame(width: 300, height: 300)
                
                Text("Species: \(viewModel.species)")
                    .font(.subheadline)
                
                Text("Status: \(viewModel.status)")
                    .font(.subheadline)
                
                Text("Origin: \(viewModel.origin)")
                    .font(.subheadline)
                
                if let type = viewModel.type {
                    Text("Type: \(type)")
                        .font(.subheadline)
                }
                
                if let createdDate = viewModel.createdFormatted {
                    Text("Created Date: \(createdDate)")
                        .font(.subheadline)
                }

                Spacer()
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
        }
        .navigationTitle(viewModel.name)
        .navigationBarTitleDisplayMode(.inline)
    }
    
}

#Preview {
    
    Text("CharacterDetailView Preview")
    
}
