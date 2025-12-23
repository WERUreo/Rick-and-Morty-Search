//
//  ResponseInfo.swift
//  Rick and Morty Search
//
//  Created by Keli'i Martin on 12/22/25.
//

import Foundation

struct ResponseInfo: Decodable {
    
    let count: Int
    let pages: Int
    let next: String?
    let prev: String?
    
}
