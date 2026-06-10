//
//  Country.swift
//  WorldExplorer
//
//  Created by Oscar De Villiers on 2026/06/01.
//

import Foundation

struct Country: Codable, Identifiable {
    
    let id = UUID().uuidString
    var name: Name
    var flag: String
    
    enum CodingKeys: String, CodingKey {
        case name
        case flag
    }
}

struct Name: Codable, Hashable {
    var common: String
}
