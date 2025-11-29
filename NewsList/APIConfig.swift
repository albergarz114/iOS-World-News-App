import Foundation

enum APIKeys {
    static var newsKey: String {
        // Read from Info.plist (which gets value from Config.xcconfig)
        guard let key = Bundle.main.object(forInfoDictionaryKey: "newsAPIKey") as? String else {
            print("❌ API key not found in Info.plist")
            return "DefaultKey"
        }
        
        // Debug: Show the key is loading (masked for security)
        if key.count > 8 {
            let maskedKey = String(key.prefix(4)) + "..." + String(key.suffix(4))
            print("✅ Loaded API Key: \(maskedKey)")
        } else {
            print("❌ API Key seems too short: \(key)")
        }
        
        return key
    }
}
