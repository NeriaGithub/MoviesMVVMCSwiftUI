
import SwiftUI

@main
struct MoviesApp: App {
    
    @StateObject private var coordinator = AppCoordinator()
    
    init() {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = .black
        appearance.titleTextAttributes = [.foregroundColor: UIColor.white]
        appearance.largeTitleTextAttributes = [.foregroundColor: UIColor.white]
        
        let navBar = UINavigationBar.appearance()
        navBar.standardAppearance = appearance
        navBar.scrollEdgeAppearance = appearance
        navBar.compactAppearance = appearance
        navBar.tintColor = .white
    }
    
    var body: some Scene {
        WindowGroup {
            NavigationStack(path: $coordinator.path) {
                // Initial Screen
                ViewControllerFactory.shared.make(.movies, coordinator: coordinator)
                    .navigationDestination(for: ViewControllerFactory.Screen.self) { screen in
                        ViewControllerFactory.shared.make(screen, coordinator: coordinator)
                    }
            }
            .environmentObject(coordinator)
            .preferredColorScheme(.dark)
        }
    }
}
