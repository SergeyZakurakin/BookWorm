//
//  DetailViewView.swift
//  BookWorm
//
//  Created by Sergey Zakurakin on 7/20/25.
//

import SwiftUI
import SwiftData

struct DetailViewView: View {
    
    @Environment(\.modelContext) var modelContext
    @Environment(\.dismiss) var dismiss
    @State private var isShowingDeleteAlert = false
    
    let book: BookModel
    
    var body: some View {
        ScrollView {
            ZStack(alignment: .bottomTrailing) {
                Image(book.ganre)
                    .resizable()
                    .scaledToFit()
                
                Text(book.ganre.uppercased())
                    .fontWeight(.black)
                    .padding(8)
                    .foregroundStyle(.white)
                    .background(
                        .black.opacity(0.5)
                    )
                    .clipShape(.capsule)
                    .offset(x: -5, y: -5)
            }
            Text(book.author)
                .font(.title)
                .foregroundStyle(.secondary)
            
            Text(book.review)
                .padding()
            
            RatingView(rating: .constant(book.rating))
                .font(.largeTitle)
            
        }
        .navigationTitle(book.title)
        .navigationBarTitleDisplayMode(.inline)
        .scrollBounceBehavior(.basedOnSize)
        .alert("Delete book", isPresented: $isShowingDeleteAlert) {
            Button("Delete", role: .destructive, action: deleteBook)
            Button("Cancel", role: .cancel) { }
        } message: {
            Text("Are you sure?")
        }
        .toolbar {
            Button("Delete this book", systemImage: "trash") {
                isShowingDeleteAlert = true
            }
        }
    }
    
    func deleteBook() {
        modelContext.delete(book)
        dismiss()
    }
}

#Preview {
    do {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try ModelContainer(for: BookModel.self, configurations: config)
        let exemple = BookModel(title: "Test Book", author: "Test Author", ganre: "Thriller", review: "This was a great book", rating: 3)
        
        return DetailViewView(book: exemple)
            .modelContainer(container)
    }catch {
        return Text("Faild to create ModelContainer: \(error)")
    }
    
   
}
