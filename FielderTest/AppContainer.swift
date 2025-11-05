import Foundation

final class AppContainer {
    static let shared = AppContainer()
    private init() {}

    private lazy var apiClient: APIClientType = APIClient()
    lazy var postService: PostServiceType = PostService(api: apiClient)
}
