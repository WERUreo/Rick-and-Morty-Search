//
//  CharacterDetailViewModel.swift
//  Rick and Morty Search
//
//  Created by Keli'i Martin on 12/23/25.
//

import SwiftUI
import Combine

@MainActor
final class CharacterDetailViewModel: ObservableObject {
    @Published private(set) var character: Character
    
    private lazy var isoFormatter: ISO8601DateFormatter = {
        let formatter = ISO8601DateFormatter()
        formatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        return formatter
    }()
    
    private lazy var dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        return formatter
    }()
    
    init(character: Character) {
        self.character = character
    }
    
    var name: String { character.name }
    var image: String { character.image }
    var species: String { character.species }
    var status: String { character.status.rawValue }
    var origin: String { character.origin.name }
    var type: String? { character.type.isEmpty ? nil : character.type }
    
    var createdFormatted: String? {
        guard let parseCreatedDate = parseCreatedDate(from: character.created) else {
            return nil
        }
        
        return dateFormatter.string(from: parseCreatedDate)
    }
    
    private func parseCreatedDate(from string: String) -> Date? {
        return isoFormatter.date(from: string)
    }
}
