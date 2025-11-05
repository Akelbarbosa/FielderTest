import Foundation

struct PostsEndpoint: Endpoint {
    let baseURL = Constant.baseURL
    let path = "posts"
    let method = "GET"
}

struct UserEndpoint: Endpoint {
    let baseURL = Constant.baseURL
    let path = "users"
    let method = "GET"
}


//MARK: - Post

struct PostDTO: Decodable, Identifiable {
    let userId: Int
    let id: Int
    let title: String
    let body: String
    var userName: String?
    
}


//MARK: - Authors
struct UserDTO: Decodable, Identifiable {
    var id: Int
    let name: String
    let username: String
}


//MARK: - Service
protocol PostServiceType {
    func fetchPosts() async throws -> [PostDTO]
    func fetchUser() async throws -> [UserDTO]
}

struct PostService: PostServiceType {
    let api: APIClientType
    
    func fetchPosts() async throws -> [PostDTO] {
        try await api.send(PostsEndpoint(), decode: [PostDTO].self)
    }
    
    func fetchUser() async throws -> [UserDTO] {
        try await api.send(UserEndpoint(), decode: [UserDTO].self)
    }
}
