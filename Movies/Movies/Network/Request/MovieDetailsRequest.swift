//
//  MovieDetailsRequest.swift
//  Movies
//
//  Created by neria jerafi  on 20/12/2025.
//

import Foundation

struct MovieDetailsRequest: APIRequest{
    typealias Response = MovieDetailsResponse
    private var movieID: String
    init(movieID: String){
        self.movieID = movieID
    }
    
    var url: URL? {
        URL(string: "https://www.omdbapi.com/?apikey=53075e6&i=\(movieID)")
    }
    
    var method: HTTPMethod {.get }
    
    
}
