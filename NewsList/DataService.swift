//
//  DataService.swift
//  NewsList
//
//  Created by Alberto Garza on 24.11.25.
//

import Foundation

struct DataService {
    
    func newsSearch(text: String? = nil, number: Int? = nil, categories: String? = nil, entities: String? = nil) async -> [News] {
        
        var urlComponents = URLComponents(string: "https://api.worldnewsapi.com/search-news")!
        
        var queryItems = [URLQueryItem(name: "api-key", value: APIKeys.newsKey)]
        
        if let text = text {
            queryItems.append(URLQueryItem(name: "text", value: text))
        }
        
        if let number = number {
            queryItems.append(URLQueryItem(name: "number", value: "\(number)"))
        }
        
        if let categories = categories {
            queryItems.append(URLQueryItem(name: "categories", value: categories))
        }
        
        if let entities = entities {
            queryItems.append(URLQueryItem(name: "entities", value: entities))
        }
        
        urlComponents.queryItems = queryItems
        
        if let url = urlComponents.url {
            var request = URLRequest(url: url)
            //request.addValue(APIKeys.newsKey, forHTTPHeaderField: "Authorization")
            request.addValue("application/json", forHTTPHeaderField: "accept")
            
            do {
                let (data, _) = try await URLSession.shared.data(for: request)
                
                // ADD THIS ONE LINE:
                print("📄 RAW JSON: \(String(data: data, encoding: .utf8) ?? "No data")")
                
                _ = JSONDecoder()
                do {
                    _ = String(data: data, encoding: .utf8)
                    let apiObject = try JSONDecoder().decode(APIObject.self, from: data)
                    
                    return apiObject.news
                } catch {
                    print("Error: \(error)")
                    return []
                }
            } catch {
                print("Network error: \(error)")
                return []
            }
        }
        return []
    }
}
