//  ListView.swift
//  NewsList
//

import SwiftUI
import SwiftData

struct ListView: View {
    
    @Environment(NewsModel.self) var model
    @Environment(\.modelContext) private var modelContext
    @Query private var savedNews: [SavedNews]
    @State private var repository: NewsRepository?
    @State private var showSaved = false
    
    // Initialize with repository
    
    var body: some View {
        ZStack {
            // Background gradient
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 0.07, green: 0.33, blue: 0.82),
                    Color(red: 0.23, green: 0.63, blue: 0.95),
                    Color(red: 0.35, green: 0.81, blue: 0.98)
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack {
                // MARK: - Top Buttons
                HStack {
                    Button(showSaved ? "Show API" : "Show Saved") {
                        showSaved.toggle()
                    }
                    .buttonStyle(.borderedProminent)
                    
                    // ADD DEBUG BUTTONS
                    //Button("Debug Data") {
                    //    repository?.printAllSavedNews()
                    //}
                    //.buttonStyle(.bordered)
                    //.tint(.purple)
                    
                    if showSaved && !savedNews.isEmpty {
                        Button("Clear All") {
                            repository?.deleteAllNews()
                            
                        }
                        .buttonStyle(.bordered)
                        .tint(.red)
                    }
                }
                .padding()
                
                // MARK: - News List
                List {
                    if showSaved {
                        // Saved news
                        if savedNews.isEmpty {
                            Text("No saved news")
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity, alignment: .center)
                                .listRowBackground(Color.clear)
                        } else {
                            ForEach(savedNews) { savedNew in
                                SavedNewsCard(
                                    savedNews: savedNew,
                                    onUpdate: {
                                        repository?.starNews(savedNew)
                                    },
                                    onDelete: {
                                        repository?.deleteNews(savedNew)
                                    }
                                )
                                .listRowBackground(Color.clear)
                                .onTapGesture {
                                    let new = News(
                                        id: savedNew.id,
                                        title: savedNew.title,
                                        text: savedNew.text,
                                        summary: savedNew.summary,
                                        image: savedNew.image,
                                        language: savedNew.language
                                    )
                                    model.selectedNew = new
                                }
                            }
                        }
                    } else {
                        // API news
                        if model.news.isEmpty {
                            Text("No news available")
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity, alignment: .center)
                                .listRowBackground(Color.clear)
                        } else {
                            ForEach(model.news) { new in
                                APINewsCard(new: new) {
                                    repository?.saveNews(new)
                                }
                                .listRowBackground(Color.clear)
                                .onTapGesture {
                                    model.selectedNew = new
                                }
                            }
                        }
                    }
                }
                .listStyle(PlainListStyle())
                .scrollContentBackground(.hidden)
            }
        }
        
        .onAppear {
                // Initialize repository here when modelContext is available
                if repository == nil {
                repository = NewsRepository(modelContext: modelContext)
                    repository?.printSavedNewsCount() // DEBUG
                }
            }
    }
    
    // MARK: - Save API news
    //private func saveNews(_ news: News) {
    //    repository?.saveNews(news)
    //}
}

#Preview {
    ListView()
        .environment(NewsModel())
}
