//
//  NewsSearch.swift
//  NewsList
//
//  Created by Alberto Garza on 24.11.25.
//

import Foundation

struct APIObject: Decodable {
    var news: [News] = []
    var offset: Int?
    var number: Int?
    var available: Int?
}

struct News: Decodable, Identifiable {
    var id: Int?
    var title: String?
    var text: String?
    var summary: String?
    var url: String?
    var image: String?
    var video: String?
    var publishDate: String?
    var authors: [String]?
    var category: String?
    var language: String?
    var sourceCountry: String?
    var sentiment: Double?
    
    enum CodingKeys: String, CodingKey {
        case id
        case title
        case text
        case summary
        case url
        case image
        case video
        case publishDate = "publish_date"
        case authors
        case category
        case language
        case sourceCountry = "source_country"
        case sentiment
    }
}
