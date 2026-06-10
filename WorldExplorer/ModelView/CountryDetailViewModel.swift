//
//  CountryDetailViewModel.swift
//  WorldExplorer
//
//  Created by Oscar De Villiers on 2026/06/02.
//

import Foundation

@Observable
class CountryDetailViewModel {
    
    var countryDetail = CountryDetail()
    var countryName = "germany"
    var urlString = "https://restcountries.com/v3.1/name/germany"
    
    func getData() async {
        urlString = "https://restcountries.com/v3.1/name/\(countryName)"
        print("🕸️ We are accessing the url \(urlString)")
        
        guard let url = URL(string: urlString) else {
            print("😡 ERROR: Failed to access url \(urlString)")
            return
        }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            guard let countryDetail = try? JSONDecoder().decode([CountryDetail].self, from: data) else {
                print("😡 JSON ERROR: Fail to decode JSON from url \(urlString)")
                return
            }
            self.countryDetail = countryDetail.first ?? CountryDetail()
            print("countryDetail: \(countryDetail.first ?? CountryDetail())")
        } catch {
            print("😡 JSON ERROR: Fail to load and decode data from url \(urlString)")
        }
    }

}
