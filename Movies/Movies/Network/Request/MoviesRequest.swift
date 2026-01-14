//
//  MoviesRequest.swift
//  Movies
//
//  Created by neria jerafi  on 18/12/2025.
//

import Foundation


struct MoviesRequest: APIRequest {

    typealias Response = MoviesResponse

    var url: URL? {
        URL(string: "https://www.omdbapi.com/?apikey=53075e6&s=lion")
    }

    var method: HTTPMethod { .get }
}
