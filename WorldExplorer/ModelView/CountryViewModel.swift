//
//  CountryViewModel.swift
//  WorldExplorer
//
//  Created by Oscar De Villiers on 2026/06/02.
//

import Foundation

@Observable
class CountryViewModel {
    
    var countries: [Country] = []
    var region = "europe"
    var urlString = "https://restcountries.com/v3.1/region/europe"
    
    func getData() async {
        urlString = "https://restcountries.com/v3.1/region/\(region)"
        print("🕸️ We are accessing the url \(urlString)")
        
        guard let url = URL(string: urlString) else {
            print("😡 ERROR: Failed to access url \(urlString)")
            return
        }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            guard let countries = try? JSONDecoder().decode([Country].self, from: data) else {
                print("😡 JSON ERROR: Fail to decode JSON from url \(urlString)")
                return
            }
            self.countries = countries
        } catch {
            print("😡 JSON ERROR: Fail to load and decode data from url \(urlString)")
        }
    }

}
