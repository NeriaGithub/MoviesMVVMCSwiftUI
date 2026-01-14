import UIKit

final class ImageLoader {

    static let shared = ImageLoader()

    private let cache = NSCache<NSString, UIImage>()
    private let session: URLSession

    private init(session: URLSession = .shared) {
        self.session = session
    }

    func loadImage(from urlString: String) async throws -> UIImage {
        guard
            !urlString.isEmpty,
            urlString != "N/A",
            let url = URL(string: urlString)
        else {
            throw ImageLoaderError.invalidURL
        }

        if let cachedImage = cache.object(forKey: urlString as NSString) {
            return cachedImage
        }

        let (data, response) = try await session.data(from: url)

        guard
            let httpResponse = response as? HTTPURLResponse,
            200..<300 ~= httpResponse.statusCode
        else {
            throw ImageLoaderError.invalidResponse
        }

        guard let image = UIImage(data: data) else {
            throw ImageLoaderError.decodingFailed
        }

        cache.setObject(image, forKey: urlString as NSString)
        return image
    }
}
