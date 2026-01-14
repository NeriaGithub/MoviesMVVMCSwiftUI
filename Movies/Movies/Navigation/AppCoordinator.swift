
import Foundation
import SwiftUI

import Foundation
import SwiftUI

@MainActor
class AppCoordinator: ObservableObject {
    @Published var path = NavigationPath()
    
    // ViewModel held here to persist transition state
    @Published var moviesViewModel = MoviesViewModel()
    
    init() {
        // Setup callback or observation if needed
        moviesViewModel.onSelectMovie = { [weak self] _ in
            self?.showDetails()
        }
    }
    
    func start() {
        path = NavigationPath()
        // Optional: clear VM selection
        moviesViewModel.selectedMovieID = nil
    }
    
    func showDetails() {
        path.append(ViewControllerFactory.Screen.movieDetails)
    }
}
