//
//  NewsRepository.swift
//  NewsList
//
//  Created by Alberto Garza on 27.11.25.
//

import Foundation
import SwiftUI
import SwiftData


// NewsRepository.swift


@MainActor
final class NewsRepository {
    
    private let modelContext: ModelContext
    
    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }
    
    // CREATE
    func saveNews(_ news: News) {
        let savedNews = SavedNews(from: news)
        modelContext.insert(savedNews)
        saveContext()
        printSavedNewsCount() // ADD THIS
    }
    
    // READ
    func fetchAllSavedNews() -> [SavedNews] {
        let descriptor = FetchDescriptor<SavedNews>()
        return (try? modelContext.fetch(descriptor)) ?? []
    }
    
    // UPDATE
    func updateNews(_ news: SavedNews, newTitle: String? = nil, newText: String? = nil) {
        if let newTitle = newTitle { news.title = newTitle }
        if let newText = newText { news.text = newText }
        saveContext()
    }
    
    
    // UPDATE with star prefix (your specific case)
    func starNews(_ news: SavedNews) {
        news.title = "⭐\(news.title ?? "No Title")"
        saveContext()
    }
    
    
    // DELETE
    func deleteNews(_ news: SavedNews) {
        modelContext.delete(news)
        saveContext()
    }
    
    
    // DELETE ALL
    func deleteAllNews() {
        let allNews = fetchAllSavedNews()
        for news in allNews {
            modelContext.delete(news)
        }
        saveContext()
        printSavedNewsCount() // DEBUG
    }
    
    
    
    // for DEBUG PURPOSES
    func printSavedNewsCount() {
        let count = fetchAllSavedNews().count
        print("📊 SWIFTDATA DEBUG: \(count) saved news items")
    }
    
    
    // for DEBUG PURPOSES
    func printAllSavedNews() {
        let allNews = fetchAllSavedNews()
        print("📋 SWIFTDATA DEBUG: All Saved News:")
        
        for (index,news) in allNews.enumerated() {
            
            let idString: String
                if let id = news.id {
                    idString = "\(id)"  // Convert Int to String
                } else {
                    idString = "No ID"
                }
            
            print("  [\(index)] ID: \(idString)")
            print("      Title: \(news.title ?? "No Title")")
            print("      Language: \(news.language ?? "No Language")")
            print("      Image: \(news.image ?? "No Image")")
            print("      ---")
        }
    }
    
    // for DEBUG PURPOSES
    func testCRUDOperations() {
        print("🧪 TESTING CRUD OPERATIONS...")
        // Test Create
        let testNews = News(
            id: Int(Date().timeIntervalSince1970),
            title: "Test News Title",
            text: "Test news content",
            summary: "Test summary",
            image: "test.jpg",
            language: "en"
        )
        
        print("📝 Creating test news...")
        saveNews(testNews)
        
        // Test Read
        let allNews = fetchAllSavedNews()
        print("📖 Found \(allNews.count) news items")
        
        // Test Update
        if let lastNews = allNews.last {
            print("✏️ Updating news title...")
            starNews(lastNews)
        }
        
        // Final count
        printSavedNewsCount()
    }
    
    private func saveContext() {
        try? modelContext.save()
    }
}
