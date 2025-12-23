//
//  Response.swift
//  Rick and Morty Search
//
//  Created by Keli'i Martin on 12/22/25.
//

import Foundation

struct Response: Decodable {
    
    let info: ResponseInfo
    let results: [Character]
    
}
