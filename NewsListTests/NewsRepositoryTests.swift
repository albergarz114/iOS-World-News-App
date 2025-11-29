


import XCTest
import SwiftData
@testable import NewsList

// AI-Assisted Development Note:
// This repository pattern was architected with DeepSeek AI consultation
// to ensure testability and clean data layer separation
@MainActor
final class NewsRepositoryTests: XCTestCase {
    
    private var repository: NewsRepository!
    
    override func setUp() {
        super.setUp()
        // We'll test with a real ModelContext for now
        // In a real project, you'd use in-memory storage
        let container = try! ModelContainer(for: SavedNews.self, configurations: ModelConfiguration(isStoredInMemoryOnly: true))
        let modelContext = ModelContext(container)
        repository = NewsRepository(modelContext: modelContext)
    }
    
    override func tearDown() {
        repository = nil
        super.tearDown()
    }
    
    
    // MARK: - Save News Tests
    func testSaveNews_InsertsIntoContext() {
        // Given
        let news = News(
            id: 1,
            title: "Test Title",
            text: "Test Text",
            summary: "Test Summary",
            image: "test.jpg",
            language: "en"
        )
        
        // When
        repository.saveNews(news)
        
        // Then - Check that we can fetch it back
        let savedNews = repository.fetchAllSavedNews()
        XCTAssertEqual(savedNews.count, 1)
        XCTAssertEqual(savedNews.first?.title, "Test Title")
    }
    
    
    // MARK: - Fetch All News Tests
    func testFetchAllSavedNews_ReturnsEmptyArray() {
        // When
        let result = repository.fetchAllSavedNews()
        
        // Then
        XCTAssertTrue(result.isEmpty)
    }
    
    func testFetchAllSavedNews_ReturnsSavedItems() {
        // Given
        let news = News(
            id: 1,
            title: "Test News",
            text: "Test Text",
            summary: "Test Summary",
            image: "test.jpg",
            language: "en"
        )
        repository.saveNews(news)
        
        // When
        let result = repository.fetchAllSavedNews()
        
        // Then
        XCTAssertEqual(result.count, 1)
        XCTAssertEqual(result.first?.title, "Test News")
    }
    
    
    // MARK: - Delete Tests
    func testDeleteNews_RemovesFromContext() {
        // Given
        let news = News(
            id: 1,
            title: "Test News",
            text: "Test Text",
            summary: "Test Summary",
            image: "test.jpg",
            language: "en"
        )
        repository.saveNews(news)
        let savedNews = repository.fetchAllSavedNews().first!
        
        // When
        repository.deleteNews(savedNews)
        
        // Then
        let result = repository.fetchAllSavedNews()
        XCTAssertTrue(result.isEmpty)
    }
    
    
    
    func testDeleteAllNews_RemovesAllItems() {
        // Given
        let news1 = News(id: 1, title: "News 1", text: "Text 1", summary: "Summary 1", image: "img1.jpg", language: "en")
        let news2 = News(id: 2, title: "News 2", text: "Text 2", summary: "Summary 2", image: "img2.jpg", language: "en")
        repository.saveNews(news1)
        repository.saveNews(news2)
        
        // When
        repository.deleteAllNews()
        
        // Then
        let result = repository.fetchAllSavedNews()
        XCTAssertTrue(result.isEmpty)
    }
    
    
    // MARK: - Update Tests
    func testStarNews_AddsStarToTitle() {
        // Given
        let news = News(
            id: 1,
            title: "Original Title",
            text: "Test Text",
            summary: "Test Summary",
            image: "test.jpg",
            language: "en"
        )
        repository.saveNews(news)
        let savedNews = repository.fetchAllSavedNews().first!
        
        // When
        repository.starNews(savedNews)
        
        // Then
        let updatedNews = repository.fetchAllSavedNews().first!
        XCTAssertEqual(updatedNews.title, "⭐Original Title")
    }
    
    
    func testStarNews_WithNilTitle() {
        // Given
        let news = News(
            id: 1,
            title: nil,
            text: "Test Text",
            summary: "Test Summary",
            image: "test.jpg",
            language: "en"
        )
        repository.saveNews(news)
        let savedNews = repository.fetchAllSavedNews().first!
        
        // When
        repository.starNews(savedNews)
        
        // Then
        let updatedNews = repository.fetchAllSavedNews().first!
        XCTAssertEqual(updatedNews.title, "⭐No Title")
    }
}
