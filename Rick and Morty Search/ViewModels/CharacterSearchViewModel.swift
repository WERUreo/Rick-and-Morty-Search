//
//  CharacterSearchViewModel.swift
//  Rick and Morty Search
//
//  Created by Keli'i Martin on 12/22/25.
//

import SwiftUI
import Combine

@MainActor
final class CharacterSearchViewModel: ObservableObject {
    
    @Published var characters: [Character] = []
    @Published var isLoading: Bool = false
    
    private let networkService: NetworkService
    
    init(service: NetworkService = NetworkService()) {
        self.networkService = service
    }
    
    func load(name: String? = nil) async {
        
        isLoading = true
        defer { isLoading = false }
        
        do {
            characters = try await networkService.searchCharacters(name: name ?? "")
        } catch {
            print("Error fetching characters")
            characters = []
        }
        
    }
    
}
