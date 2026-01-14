//
//  MovieDetailsViewModel.swift
//  Movies
//
//  Created by neria jerafi  on 20/12/2025.
//

import Foundation


import Foundation
import Combine

@MainActor
class MovieDetailsViewModel: ObservableObject {
    
    private var movieID: String
    @Published var movieDetails: MovieDetailsResponse?
    @Published var isLoading: Bool = false
    
    init(movieID: String) {
        self.movieID = movieID
    }
    
    var title: String {
        movieDetails?.title ?? ""
    }
    var year: String {
        movieDetails?.year ?? ""
    }
    var plot: String {
        movieDetails?.plot ?? ""
    }
    var poster: String{
        self.movieDetails?.poster ?? ""
    }
    
    func movieData() async {
        isLoading = true
        defer {
            isLoading = false
        }
        do {
            let request = MovieDetailsRequest(movieID: self.movieID)
            self.movieDetails = try await APIClient.shared.execute(request)
        } catch {
            print("Error: \(error)")
        }
    }
}
