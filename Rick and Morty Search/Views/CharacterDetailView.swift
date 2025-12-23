
//
//  CharacterDetailView.swift
//  Rick and Morty Search
//
//  Created by Keli'i Martin on 12/22/25.
//

import SwiftUI

struct CharacterDetailView: View {
    
    let character: Character

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(character.name)
                    .font(.largeTitle)
                    .bold()

                Spacer()
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
        }
        .navigationTitle(character.name)
        .navigationBarTitleDisplayMode(.inline)
    }
    
}

#Preview {
    
    Text("CharacterDetailView Preview")
    
}
