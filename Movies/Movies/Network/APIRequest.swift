import Foundation
protocol APIRequest {
    associatedtype Response: Decodable

    var url: URL? { get }
    var method: HTTPMethod { get }
    var headers: [String: String] { get }
    var body: Data? { get }
}

extension APIRequest {
    var headers: [String: String] { [:] }
    var body: Data? { nil }
}
