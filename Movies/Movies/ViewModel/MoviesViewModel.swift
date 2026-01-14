//
//  MoviesViewModel.swift
//  Movies
//
//  Created by neria jerafi  on 18/12/2025.
//


import Foundation


import Foundation
import Combine

@MainActor
class MoviesViewModel: ObservableObject {
    
    @Published var movies: [MoviesResponse.MovieResponse] = []
    @Published var moviesVM: [MovieCellVieModel] = []
    @Published var isLoading: Bool = false
    @Published var loadingProgress: Double = 0.0
    @Published var selectedMovieID: String?
    
    var onSelectMovie: ((String) -> Void)?
    
    init() {}
    
    func selectMovie(at index: Int) {
        let movieID = moviesVM[index].imdbID
        self.selectedMovieID = movieID
        onSelectMovie?(movieID)
    }
    
    func loadMovies() async {
        isLoading = true
        loadingProgress = 0.0
        defer {
            isLoading = false
            loadingProgress = 1.0
        }
        
        do {
            // Simulate loading with progress
            for _ in 0..<100 {
                try? await Task.sleep(nanoseconds: 15_000_000) // 0.015s * 100 = 1.5s
                loadingProgress += 0.01
            }
            let request = MoviesRequest()
            let response = try await APIClient.shared.execute(request)
            self.movies = response.search?.compactMap { $0 } ?? []
            self.movies.sort {
                ($0.year ?? "") < ($1.year ?? "")
            }
            self.moviesVM = self.movies.map { MovieCellVieModel(movie: $0) }
        } catch {
            print(error)
        }
    }
}
