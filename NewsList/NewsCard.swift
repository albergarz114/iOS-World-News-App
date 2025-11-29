//
//  NewsCard.swift
//  NewsList
//
//  Created by Alberto Garza on 25.11.25.
//

import Foundation
import SwiftUI
import SwiftData


// --------------------------------------
// MARK: - API News Card (from API data)
// --------------------------------------

struct APINewsCard: View {
    let new: News
    let onSave: () -> Void
    
    var body: some View {
        
        VStack {
            Divider()
                
            AsyncImage(url: URL(string: new.image ?? "")) { image in
                image
                    .resizable()
                    .scaledToFit()
                    .frame(height: 120)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            } placeholder: {
                ProgressView()
            }
            Spacer()
            Text("Title: \(new.title ?? "No Title")")
                .font(.headline)
            
            Text("Language: \(new.language ?? "No Langugage")")
            Divider()
            
            Button("Save") {
                onSave()
            }
            .buttonStyle(.bordered)
            .tint(.green)
        }
        .background(Color.white)
        .cornerRadius(10)
        .shadow(radius: 5)
    }
}


// --------------------------------------
// MARK: - Saved News Card (SwiftData)
// --------------------------------------
struct SavedNewsCard: View {
    let savedNews: SavedNews
    let onUpdate: (() -> Void)?
    let onDelete: (() -> Void)?
    
    var body: some View {
        
        VStack {
            Divider()
            
            AsyncImage(url: URL(string: savedNews.image ?? "")) { image in
                image
                    .resizable()
                    .scaledToFit()
                    .frame(height: 120)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            } placeholder: {
                ProgressView()
            }
            Spacer()
            Text("Title: \(savedNews.title ?? "No Title")")
                .font(.headline)
            
            Text("Language: \(savedNews.language ?? "No Langugage")")
            Divider()
            
            if let onUpdate = onUpdate {
                VStack {
                    Button("Update") {
                        onUpdate()
                    }
                }
                .buttonStyle(.bordered)
                .font(.caption)
                .tint(.orange)
            }
            
            if let onDelete = onDelete {
                VStack {
                    Button("Delete") {
                        onDelete()
                    }
                }
                .buttonStyle(.bordered)
                .font(.caption)
                .tint(.red)
            }
        }
    }
}
