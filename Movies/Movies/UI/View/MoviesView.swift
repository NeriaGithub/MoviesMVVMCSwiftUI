
import SwiftUI

struct MoviesView: View {
    
    @ObservedObject var viewModel: MoviesViewModel
    
    var body: some View {
        Group {
            if viewModel.isLoading {
                VStack(spacing: 8) {
                    ProgressView()
                        .tint(.white)
                    Text("Loading movies... \(Int(viewModel.loadingProgress * 100))%")
                        .foregroundColor(.white)
                        .font(.system(size: 20))
                }
            } else {
                List(viewModel.moviesVM.indices, id: \.self) { index in
                    Button {
                        viewModel.selectMovie(at: index)
                    } label: {
                        MovieCellView(movie: viewModel.moviesVM[index])
                    }
                    .listRowBackground(Color.clear)
                }
                .listStyle(.plain)
            }
        }
        .navigationTitle("Movies")
        .background(Color.black)
        .scrollContentBackground(.hidden)
        .task {
            await viewModel.loadMovies()
        }
    }
}
