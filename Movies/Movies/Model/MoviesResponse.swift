//
//  MoviesResponse.swift
//  Movies
//
//  Created by neria jerafi  on 18/12/2025.
//

import Foundation

struct MoviesResponse: Decodable {
    
    struct MovieResponse: Decodable {
        let title: String?
        let year: String?
        let imdbID: String?
        let type: String?
        let poster: String?

        enum CodingKeys: String, CodingKey {
            case title = "Title"
            case year = "Year"
            case imdbID
            case type = "Type"
            case poster = "Poster"
        }
    }
    
    
    let search: [MovieResponse]?
    let totalResults: String?
    let response: String?

    enum CodingKeys: String, CodingKey {
        case search = "Search"
        case totalResults
        case response = "Response"
    }
}
