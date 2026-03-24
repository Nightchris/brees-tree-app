import SwiftUI

/// Bree's Tree color palette — warm, nature-forward, clean
enum BTColors {
    // MARK: - Primary
    static let primaryGreen = Color(hex: "4CAF7D")
    static let darkGreen = Color(hex: "2E7D53")
    static let lightGreen = Color(hex: "A8D5BA")
    
    // MARK: - Neutrals
    static let background = Color(hex: "F7F5F0")
    static let cardBackground = Color.white
    static let textPrimary = Color(hex: "2C3E2D")
    static let textSecondary = Color(hex: "7A8B7E")
    static let divider = Color(hex: "E8E5DF")
    
    // MARK: - Accents
    static let warmAccent = Color(hex: "E8B86D")       // gold/amber for streaks
    static let softBrown = Color(hex: "A68B6B")        // earth tone
    static let skyBlue = Color(hex: "87CEEB")          // progress/info
    
    // MARK: - Semantic
    static let success = Color(hex: "4CAF7D")
    static let warning = Color(hex: "E8B86D")
    static let error = Color(hex: "D9534F")
    static let info = Color(hex: "87CEEB")
}

// MARK: - Hex Color Extension

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255,
                            (int >> 8) * 17,
                            (int >> 4 & 0xF) * 17,
                            (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255,
                            int >> 16,
                            int >> 8 & 0xFF,
                            int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24,
                            int >> 16 & 0xFF,
                            int >> 8 & 0xFF,
                            int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
