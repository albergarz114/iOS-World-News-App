import SwiftData
@testable import NewsList

// Use composition instead of inheritance since ModelContext can't be subclassed
final class MockModelContext {
    var insertedObjects: [any PersistentModel] = []
    var deletedObjects: [any PersistentModel] = []
    var saveCalled = false
    var fetchError: Error?
    var mockFetchResults: [SavedNews] = []
    
    func insert(_ object: some PersistentModel) {
        insertedObjects.append(object)
    }
    
    func delete(_ object: some PersistentModel) {
        deletedObjects.append(object)
    }
    
    func save() throws {
        saveCalled = true
        if let error = fetchError {
            throw error
        }
    }
    
    func fetch<T: PersistentModel>(_ descriptor: FetchDescriptor<T>) throws -> [T] {
        if let error = fetchError {
            throw error
        }
        return mockFetchResults.compactMap { $0 as? T }
    }
}

extension SavedNews {
    convenience init(id: Int, title: String? = nil, text: String? = nil, summary: String? = nil, image: String? = nil, language: String? = nil) {
        self.init()
        self.id = id
        self.title = title
        self.text = text
        self.summary = summary
        self.image = image
        self.language = language
    }
}
