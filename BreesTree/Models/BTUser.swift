import Foundation

/// Represents a Bree's Tree user profile stored in Firestore at `users/{uid}`
struct BTUser: Codable, Identifiable {
    var id: String                      // Firebase UID
    var displayName: String
    var email: String?
    var avatarURL: String?
    var joinedDate: Date
    
    // Lifetime stats
    var lifetimeSteps: Int
    var totalTreesPlanted: Int
    var currentStreak: Int              // consecutive days meeting step goal
    var longestStreak: Int
    
    // Preferences
    var dailyStepGoal: Int              // default 8000
    var notificationsEnabled: Bool
    var healthKitConnected: Bool
    
    // Onboarding
    var hasCompletedOnboarding: Bool
    
    static var empty: BTUser {
        BTUser(
            id: "",
            displayName: "",
            email: nil,
            avatarURL: nil,
            joinedDate: Date(),
            lifetimeSteps: 0,
            totalTreesPlanted: 0,
            currentStreak: 0,
            longestStreak: 0,
            dailyStepGoal: 8000,
            notificationsEnabled: true,
            healthKitConnected: false,
            hasCompletedOnboarding: false
        )
    }
    
    // MARK: - Mock Data
    /// ⚠️ MOCK DATA — for development/preview only
    static var mock: BTUser {
        BTUser(
            id: "mock-uid-001",
            displayName: "Bree",
            email: "bree@example.com",
            avatarURL: nil,
            joinedDate: Calendar.current.date(byAdding: .day, value: -45, to: Date())!,
            lifetimeSteps: 387_500,
            totalTreesPlanted: 38,
            currentStreak: 7,
            longestStreak: 14,
            dailyStepGoal: 8000,
            notificationsEnabled: true,
            healthKitConnected: true,
            hasCompletedOnboarding: true
        )
    }
}
