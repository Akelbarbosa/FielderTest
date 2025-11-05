//
//  PostListView.swift
//  FielderTest
//
//  Created by Akel barbosa on 5/11/25.
//


import SwiftUI

struct PostListView: View {
    @StateObject var vm = PostListViewModel()
    @State var isCreatePost: Bool = false
    
    var body: some View {
        NavigationView {
                
            ZStack{
                List(vm.posts) { post in
                    NavigationLink(destination: PostDetailView(post: post)) {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(post.title).font(.headline)
                            Text(post.body).font(.subheadline).lineLimit(2)
                        }
                    }
                }
                .overlay {
                    if vm.isLoading { ProgressView("Loading…") }
                    if vm.posts.isEmpty && !vm.isLoading { emptyPostMessage() }
                    
                }
                .toolbar(content: {
                    Button {
                        isCreatePost = true
                    } label: {
                        Image(systemName: "plus.circle")
                            .resizable()
                           
                    }
                })
                .refreshable { vm.load() }
                .navigationTitle("Posts")
                .task { vm.load() }
                .sheet(isPresented: $isCreatePost, content: {
                    createPostForm()
                
                })
                .alert("Error", isPresented: .constant(vm.error != nil)) {
                    Button("OK") { vm.load() }
                } message: { Text(vm.error ?? "") }
                    
            }
    
        }
        

    }
    
    //MARK: - Components
    private func emptyPostMessage() -> some View {
        VStack{
            Text("No hay posts aun")
            
            Button {
                isCreatePost = true
            } label:  {
                Text("Crear nuevo post")
                    .font(.title)
                    .foregroundStyle(.black)
                    .background(.green)
            }
            .buttonStyle(.bordered)
        }
    }
    
    private func createPostForm() -> some View {
        VStack(spacing: 15) {
            
            TextField("Titulo", text: $vm.titlePost)
                .font(.body)
                .foregroundStyle(vm.formError ? .red : .black)
            
            TextField("Description", text: $vm.bodyPost)
                .font(.body)
                .foregroundStyle(vm.formError ? .red : .black)
            
            if vm.formError {
                Text("Los campos no pueden estar vacios")
                    .font(.body)
                    .foregroundStyle(.red)
            }
            
            Button {
                vm.savePost()
            } label: {
                Text("Guardar")
                    .font(.body)
                    .foregroundColor(.white)
                    
                    
            }
            .background(.green)
            .buttonStyle(.bordered)
            
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(.horizontal, 20)
    }
}
