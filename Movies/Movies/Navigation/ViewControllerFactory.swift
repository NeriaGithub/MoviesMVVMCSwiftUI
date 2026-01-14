
import SwiftUI

final class ViewControllerFactory {

    static let shared = ViewControllerFactory()
    private init() {}

    // MARK: - Screen enum
    enum Screen {
        case movies
        case movieDetails


        var identifier: String {
            switch self {
            case .movies:
                return "Movies"
            case .movieDetails:
                return "MovieDetails"
            }
        }
    }

    // MARK: - Factory

    // MARK: - Factory

    @MainActor
    @ViewBuilder
    func make(_ screen: Screen, coordinator: AppCoordinator) -> some View {
        switch screen {
        case .movies:
           MoviesView(viewModel: coordinator.moviesViewModel)
            
        case .movieDetails:
            if let movieID = coordinator.moviesViewModel.selectedMovieID {
                MovieDetailsView(movieID: movieID)
            }
        }
    }
}
// Add Hashable conformance to Screen for NavigationPath
extension ViewControllerFactory.Screen: Hashable {
    static func == (lhs: ViewControllerFactory.Screen, rhs: ViewControllerFactory.Screen) -> Bool {
        return lhs.identifier == rhs.identifier
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(identifier)
    }
}
