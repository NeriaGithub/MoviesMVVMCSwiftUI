
import SwiftUI

struct MovieDetailsView: View {
    @StateObject private var viewModel: MovieDetailsViewModel
    
    init(movieID: String) {
        _viewModel = StateObject(wrappedValue: MovieDetailsViewModel(movieID: movieID))
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                if viewModel.isLoading {
                    ProgressView()
                } else {
                    AsyncImage(url: URL(string: viewModel.poster)) { image in
                        image.resizable()
                    } placeholder: {
                        Color.gray.aspectRatio(0.67, contentMode: .fit)
                    }
                    .aspectRatio(contentMode: .fit)
                    .frame(maxWidth: .infinity)
                    .cornerRadius(12)
                    
                    Text(viewModel.title)
                        .font(.title2)
                        .bold()
                    
                    Text(viewModel.year)
                        .font(.title3)
                        .foregroundColor(.secondary)
                    
                    Text(viewModel.plot)
                        .font(.body)
                }
            }
            .padding()
        }
        .background(Color.black)
        .task {
            await viewModel.movieData()
        }
        .navigationTitle(viewModel.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}
