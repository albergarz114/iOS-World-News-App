//
//  NewsListApp.swift
//  NewsList
//
//  Created by Alberto Garza on 24.11.25.
//

import SwiftUI
import SwiftData

@main
struct NewsListApp: App {
    
    @State var model = NewsModel()
    
    var body: some Scene {
        WindowGroup {
            HomeView()
                .environment(model)
        }
        .modelContainer(for: SavedNews.self)
    }
}
