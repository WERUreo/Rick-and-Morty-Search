//
//  CharacterSearchView.swift
//  Rick and Morty Search
//
//  Created by Keli'i Martin on 12/22/25.
//

import SwiftUI

struct CharacterSearchView: View {
    
    @StateObject private var viewModel = CharacterSearchViewModel()
    @State private var searchText = ""
    
    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading && viewModel.characters.isEmpty {
                    ProgressView("Loading...")
                } else if viewModel.characters.isEmpty && !searchText.isEmpty {
                    ContentUnavailableView(
                        "No results",
                        systemImage: "magnifyingglass",
                        description: Text("Character not found. Try another name.")
                        )
                } else {
                    List(viewModel.characters, id: \.id) { character in
                        NavigationLink(destination: {
                            CharacterDetailView(viewModel: .init(character: character))
                        }) {
                            HStack(alignment: .center) {
                                CharacterImageView(imageURLString: character.image)
                                    .frame(width: 50, height: 50)
                                Text(character.name)
                                    .font(.headline)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Rick and Morty Search")
            .searchable(text: $searchText)
            .onChange(of: searchText) {
                Task { await viewModel.load(name: searchText) }
            }
            .task {
                await viewModel.load(name: searchText)
            }
            .refreshable {
                await viewModel.load(name: searchText)
            }
        }
    }
    
}

#Preview {
    
    CharacterSearchView()
    
}
