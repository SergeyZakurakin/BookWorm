//
//  AddBookView.swift
//  BookWorm
//
//  Created by Sergey Zakurakin on 7/17/25.
//

import SwiftUI

struct AddBookView: View {
    @Environment(\.modelContext) var modelContext
    @Environment(\.dismiss) var dismiss
    
    @State private var title: String = ""
    @State private var author: String = ""
    @State private var ganre: String = "Fantasy"
    @State private var review: String = ""
    @State private var rating: Int = 3
    
    let ganres = ["Fantasy", "Horror", "Kids", "Science Fiction", "Mystery", "Poetry", "Romance", "Thriller"]
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Name of book", text: $title)
                    TextField("Author name", text: $author)
                    
                    Picker("Ganre", selection: $ganre) {
                        ForEach(ganres, id: \.self) { ganre in
                            Text(ganre)
                            
                        }
                    }
                }
                
                Section("Write a review") {
                    TextEditor(text: $review)
                    
                    RatingView(rating: $rating)
                    }
                
                
                Section {
                    Button("Save") {
                        let newBook = BookModel(title: title, author: author, ganre: ganre, review: review, rating: rating)
                        
                        modelContext.insert(newBook)
                        dismiss()
                    }
                }
            }
            .navigationTitle("Add Book")
        }
    }
}

#Preview {
    AddBookView()
}
