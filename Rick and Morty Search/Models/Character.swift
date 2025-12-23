//
//  Character.swift
//  Rick and Morty Search
//
//  Created by Keli'i Martin on 12/22/25.
//

import Foundation

struct Character: Decodable {
    
    let id: Int
    let name: String
    let status: Status
    let species: String
    let type: String
    let gender: Gender
    let origin: Origin
    let location: Location
    let image: String
    let episode: [String]
    let url: String
    let created: String
    
}
