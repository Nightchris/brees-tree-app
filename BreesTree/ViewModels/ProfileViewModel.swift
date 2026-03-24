import Foundation

/// Manages the Profile/Settings screen data
@MainActor
final class ProfileViewModel: ObservableObject {
    @Published var user: BTUser = .empty
    @Published var notificationsEnabled: Bool = true
    @Published var healthKitConnected: Bool = false
    @Published var isLoading: Bool = false
    
    private let firestore = FirestoreManager.shared
    private let healthKit = HealthKitManager.shared
    private let notifications = NotificationManager.shared
    private let analytics = AnalyticsManager.shared
    
    func loadProfile(uid: String) async {
        isLoading = true
        do {
            if let fetchedUser = try await firestore.fetchUser(uid: uid) {
                user = fetchedUser
                notificationsEnabled = fetchedUser.notificationsEnabled
                healthKitConnected = fetchedUser.healthKitConnected
            }
        } catch {
            print("[Profile] Load error: \(error.localizedDescription)")
        }
        await notifications.checkAuthorizationStatus()
        isLoading = false
    }
    
    func toggleNotifications(_ enabled: Bool) async {
        notificationsEnabled = enabled
        if enabled {
            _ = try? await notifications.requestAuthorization()
            notifications.scheduleDailyReminder()
            analytics.logEvent(.notificationsEnabled)
        } else {
            notifications.cancelDailyReminder()
            analytics.logEvent(.notificationsDisabled)
        }
        try? await firestore.updateUser(uid: user.id, fields: ["notificationsEnabled": enabled])
    }
    
    func updateDailyGoal(_ newGoal: Int) async {
        user.dailyStepGoal = newGoal
        try? await firestore.updateUser(uid: user.id, fields: ["dailyStepGoal": newGoal])
    }
    
    /// ⚠️ PLACEHOLDER — replace with real URLs before App Store submission
    let privacyPolicyURL = URL(string: "https://example.com/privacy")!
    let termsOfServiceURL = URL(string: "https://example.com/terms")!
    
    /// ⚠️ MOCK DATA — for development/preview only
    func loadMockData() {
        user = BTUser.mock
        notificationsEnabled = true
        healthKitConnected = true
    }
}
