//
//  PostListViewModel.swift
//  FielderTest
//
//  Created by Akel barbosa on 5/11/25.
//


import Foundation
import Combine

@MainActor
final class PostListViewModel: ObservableObject {
    @Published var posts: [PostDTO] = []
    @Published var users: [UserDTO] = []
    @Published var isLoading = false
    @Published var error: String?

    @Published var titlePost: String = ""
    @Published var bodyPost: String = ""
    @Published var formError: Bool = false
    
    private let service: PostServiceType
    
    init(service: PostServiceType = AppContainer.shared.postService) {
        self.service = service
    }

    func load() {
        isLoading = true
        error = nil
        Task {
            do {
                let postResult = try await service.fetchPosts()
                users = try await service.fetchUser()
                posts = postResult.map { mappingData(post: $0, users: users)}
            } catch {
                self.error = error.localizedDescription
            }
            isLoading = false
        }
    }
    
    func savePost() {
        guard !titlePost.isEmpty && !bodyPost.isEmpty else {return formError = true }
        
        formError = false
        print("Post a guardar ", createPost())
    }
    
    //MARK: - Utils
    
    func createPost() -> PostDTO {
        let userId = 99
        let id = 0
        
        return PostDTO(
            userId: userId,
            id: id,
            title: titlePost,
            body: bodyPost
        )
    }
    
    
    private func mappingData(post: PostDTO, users: [UserDTO]) -> PostDTO {
        let userId = post.userId
        let userName = users.filter { $0.id == userId}
        var post = post
        
        post.userName = userName.first?.name
        return post
    }

    
}
