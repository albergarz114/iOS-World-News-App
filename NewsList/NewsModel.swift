//
//  NewsModel.swift
//  NewsList
//
//  Created by Alberto Garza on 24.11.25.
//

import Foundation
import SwiftUI

@Observable
class NewsModel {
    
    var news: [News] = []
    var service = DataService()
    var selectedNew: News?
    
    func fetchNews(text: String?, number: Int?, categories: String?, entities: String?) {
        Task {
            news = await service.newsSearch(text: text, number: number, categories: categories, entities: entities)
            
        }
    }
}
