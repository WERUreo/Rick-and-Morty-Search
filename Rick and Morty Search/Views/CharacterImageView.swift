//
//  CharacterImageView.swift
//  Rick and Morty Search
//
//  Created by Keli'i Martin on 12/23/25.
//

import SwiftUI

struct CharacterImageView: View {
    
    let imageURLString: String
    
    var body: some View {
        
        let imageURL = URL(string: imageURLString)
        
        if let imageURL {
            AsyncImage(url: imageURL) { phase in
                switch phase {
                case .empty:
                    ProgressView()
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFit()
                case .failure(_):
                    Image(systemName: "photo")
                        .resizable()
                        .scaledToFit()
                        .foregroundStyle(.gray)
                @unknown default:
                    EmptyView()
                }
            }
        } else {
            EmptyView()
        }
        
    }
    
}
