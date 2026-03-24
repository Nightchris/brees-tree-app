import SwiftUI

/// Bree's Tree typography system — clean, modern, readable
enum BTFonts {
    // MARK: - Headings
    static func largeTitle() -> Font {
        .system(size: 34, weight: .bold, design: .rounded)
    }
    
    static func title() -> Font {
        .system(size: 28, weight: .bold, design: .rounded)
    }
    
    static func title2() -> Font {
        .system(size: 22, weight: .semibold, design: .rounded)
    }
    
    static func title3() -> Font {
        .system(size: 20, weight: .semibold, design: .rounded)
    }
    
    // MARK: - Body
    static func body() -> Font {
        .system(size: 17, weight: .regular, design: .rounded)
    }
    
    static func bodyBold() -> Font {
        .system(size: 17, weight: .semibold, design: .rounded)
    }
    
    // MARK: - Supporting
    static func caption() -> Font {
        .system(size: 13, weight: .regular, design: .rounded)
    }
    
    static func captionBold() -> Font {
        .system(size: 13, weight: .semibold, design: .rounded)
    }
    
    static func footnote() -> Font {
        .system(size: 11, weight: .regular, design: .rounded)
    }
    
    // MARK: - Numbers (for step counts, stats)
    static func statLarge() -> Font {
        .system(size: 48, weight: .bold, design: .rounded)
    }
    
    static func statMedium() -> Font {
        .system(size: 32, weight: .bold, design: .rounded)
    }
    
    static func statSmall() -> Font {
        .system(size: 24, weight: .semibold, design: .rounded)
    }
}
