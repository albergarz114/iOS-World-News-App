//
//  SavedNews.swift
//  NewsList
//
//  Created by Alberto Garza on 25.11.25.
//
import SwiftUI
import SwiftData

@Model
final class SavedNews {
    var id: Int?
    var image: String?
    var title: String?
    var language: String?
    var text: String?
    var summary: String?
    
    init(id: Int? = nil, image: String? = nil, title: String? = nil, language: String? = nil, text: String? = nil, summary: String? = nil) {
        self.id = id
        self.image = image
        self.title = title
        self.language = language
        self.text = text
        self.summary = summary
        
    }
    
    convenience init(from news: News) {
        self.init(
            id: news.id,
            image: news.image,
            title: news.title,
            language: news.language,
            text: news.text,
            summary: news.summary
        )
    }
}
