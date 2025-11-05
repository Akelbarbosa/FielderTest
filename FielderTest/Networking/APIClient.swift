import Foundation

protocol APIClientType {
    func send<T: Decodable>(_ endpoint: Endpoint, decode: T.Type) async throws -> T
}

struct APIClient: APIClientType {
    let urlSession: URLSession = .shared
    let decoder: JSONDecoder = {
        let d = JSONDecoder()
        d.keyDecodingStrategy = .convertFromSnakeCase
        return d
    }()

    func send<T: Decodable>(_ endpoint: Endpoint, decode: T.Type) async throws -> T {
        let request = try endpoint.makeURLRequest()
        let (data, response) = try await urlSession.data(for: request)

        guard let http = response as? HTTPURLResponse else { throw URLError(.badServerResponse) }
        guard (200..<300).contains(http.statusCode) else {
            throw NSError(domain: "API", code: http.statusCode, userInfo: [NSLocalizedDescriptionKey: "HTTP \(http.statusCode)"])
        }
        return try decoder.decode(T.self, from: data)
    }
}
