//
//  BookModel.swift
//  BookWorm
//
//  Created by Sergey Zakurakin on 7/17/25.
//

import Foundation
import SwiftData

@Model
class BookModel {
    var title: String
    var author: String
    var ganre: String
    var review: String
    var rating: Int
    
    init(title: String, author: String, ganre: String, review: String, rating: Int) {
        self.title = title
        self.author = author
        self.ganre = ganre
        self.review = review
        self.rating = rating
    }
    
}
