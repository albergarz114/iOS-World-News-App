//
//  ContentView.swift
//  NewsList
//
//  Created by Alberto Garza on 24.11.25.
//

import SwiftUI


struct HomeView: View {
    
    @Environment(NewsModel.self) var model
    @State var text: String = ""
    @FocusState var queryBoxFocused: Bool
    @State var categorySelection = "sports"
    @State var cultureOn = false
    @State var technologyOn = false
    @State var selectedTab = 0
    
    var body: some View {
        
        @Bindable var model = model
        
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
            
            VStack {
                HStack {
                    TextField("Search..", text: $text)
                        .background(Color.white)
                        .foregroundColor(.black)
                        .fontWeight(.bold)
                        .cornerRadius(10)
                        .textFieldStyle(.roundedBorder)
                        .focused($queryBoxFocused)
                    
                    Button {
                        // TODO
                        model.fetchNews(text: text, number: 20, categories: getOptions(), entities: "ORG")
                        // ADD THIS LINE:
                           print("🎯 SEARCH BUTTON TAPPED - Text: '\(text)'")
                    } label: {
                        Text("Press to search")
                            .foregroundColor(.blue)
                            .padding().background(Color.white)
                            .foregroundStyle(Color.blue)
                            .cornerRadius(10)
                    }

                }
                .padding(.horizontal)
                
                if queryBoxFocused {
                    VStack {
                        Toggle("Culture", isOn: $cultureOn)
                            .foregroundStyle(Color.white)
                        Toggle("Technology", isOn: $technologyOn)
                        
                          
                    }
                    .padding(.horizontal)
                    .pickerStyle(.segmented)
                   
                }
                        ListView()
                            .onTapGesture {
                                queryBoxFocused = false
                    }
            }
        }
        .listRowSeparator(.hidden)
        //.onAppear {
        //    model.fetchNews(text: text, number: 20, categories: getOptions(), entities: "ORG")
        //}
        
        //.onAppear(perform: {
        //    print(Bundle.main.infoDictionary?["newsAPIKey"] as? String)
        //})
        .sheet(item: $model.selectedNew) { new in
            NewsViewDetail()
        }
    }
    
    func getOptions() -> String {
        var options = String()
        if cultureOn {
            options.append("culture")
        }
        if technologyOn {
            options.append("technology")
        }
        return options
    }
}

#Preview {
    HomeView()
        .environment(NewsModel())
}
