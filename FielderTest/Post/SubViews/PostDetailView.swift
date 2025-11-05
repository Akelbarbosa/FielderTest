//
//  PostDetailView.swift
//  FielderTest
//
//  Created by Akel barbosa on 5/11/25.
//


import SwiftUI

struct PostDetailView: View {
    let post: PostDTO
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                Text(post.title).font(.title2).bold()
                Text(post.body).font(.body)
                
                if let name = post.userName {
                    Text("Autor: \(name)")
                        .font(Font.caption)
                }
                
            }.padding()
        }
        .navigationTitle("Detail")
    }
}
