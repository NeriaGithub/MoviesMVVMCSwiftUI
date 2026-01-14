//
//  MovieCellVieModel.swift
//  Movies
//
//  Created by neria jerafi  on 19/12/2025.
//

import Foundation

class MovieCellVieModel{
    typealias movieResonse = MoviesResponse.MovieResponse
    private var movie: movieResonse
    init(movie: movieResonse) {
        self.movie = movie
    }
    
    var title: String {
        self.movie.title ?? ""
    }
    
    var year: String {
        self.movie.year ?? ""
    }
    
    var poster: String {
        self.movie.poster ?? ""
    }
    
    var imdbID: String {
        self.movie.imdbID ?? ""
    }
    
}
