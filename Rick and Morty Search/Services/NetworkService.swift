//
//  NetworkService.swift
//  Rick and Morty Search
//
//  Created by Keli'i Martin on 12/22/25.
//

import Foundation

final class NetworkService {
    
    let baseURLString = "https://rickandmortyapi.com/api"
    
    private let session: URLSession
    
    init(session: URLSession = .shared) {
        self.session = session
    }
    
    func searchCharacters(name: String) async throws -> [Character] {
        
        guard let url = URL(string: "\(baseURLString)/character?name=\(name)") else {
            fatalError("Invalid URL")
        }
        
        var characters = [Character]()
        
        let request = URLRequest(url: url)
        
        do {
            let (data, response) = try await session.data(for: request)
            
            guard let httpResponse = response as? HTTPURLResponse,
                  (200...299).contains(httpResponse.statusCode) else {
                throw URLError(.badServerResponse)
            }
            
            characters = try JSONDecoder().decode(Response.self, from: data).results
            print(String(describing: characters))
            return characters.sorted { $0.name < $1.name }
        } catch {
            print("Error: \(error)")
            throw error
        }
        
    }
    
}
