//
//  CountryDetail.swift
//  WorldExplorer
//
//  Created by Oscar De Villiers on 2026/06/02.
//

import Foundation

struct CountryDetail: Codable {
    var subregion: String = ""
    var capital: [String] = []
    var flags = Flag()
    var coatOfArms = CoatOfArms()
}

struct Flag: Codable {
    var png: String = ""
}

struct CoatOfArms: Codable {
    var png: String? = ""
}
