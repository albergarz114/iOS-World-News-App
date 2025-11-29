////  NewsViewDetail.swift
//  NewsList
//
//  Created by Alberto Garza on 24.11.25.
//

import SwiftUI


struct NewsViewDetail: View {
    
    @Environment(NewsModel.self) var model
    
    var body: some View {
        
        let new = model.selectedNew
        
        // DEBUG: Print what we're getting -> No video elements from the news API
            //let _ = print("Video URL: \(new?.video ?? "NONE")")
            //let _ = print("Image URL: \(new?.image ?? "NONE")")
        
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 0.07, green: 0.33, blue: 0.82), // Deep blue
                    Color(red: 0.23, green: 0.63, blue: 0.95), // Electric blue
                    Color(red: 0.35, green: 0.81, blue: 0.98)  // Sky cyan
                ]),
                startPoint: .leading,
                endPoint: .trailing
            )
            .ignoresSafeArea()
            
            HStack {
                ScrollView {
                    VStack {
                        Text("News Feed")
                            .font(Font.largeTitle.bold())
                            .foregroundColor(Color.white)
                        
                            AsyncImage(url: URL(string: new?.image ?? "")) { image in image
                                    .resizable()
                                    .scaledToFit()
                                    .cornerRadius(10)

                            } placeholder: {
                                ProgressView()
                            }
                        
                        Spacer()
                        Text("About: \(new?.text ?? "No text available")")
                        
                        Text("Summary: \(new?.summary ?? "")")
                        
                        Text("Published: \(new?.authors?.first ?? "")")
                    }
                }
            }
        }
    }
}

#Preview {
    NewsViewDetail()
}
