import Foundation
import FirebaseAnalytics

/// Event tracking for key user actions via Firebase Analytics
final class AnalyticsManager {
    static let shared = AnalyticsManager()
    
    private init() {}
    
    // MARK: - Event Definitions
    
    enum Event: String {
        case onboardingStarted = "onboarding_started"
        case onboardingCompleted = "onboarding_completed"
        case healthPermissionRequested = "health_permission_requested"
        case healthPermissionGranted = "health_permission_granted"
        case healthPermissionDenied = "health_permission_denied"
        case signIn = "sign_in"
        case signOut = "sign_out"
        case stepsSynced = "steps_synced"
        case dailyGoalMet = "daily_goal_met"
        case treeEarned = "tree_earned"
        case treePlantedSponsor = "tree_planted_sponsor"
        case treePlantedDonation = "tree_planted_donation"
        case forestViewed = "forest_viewed"
        case impactViewed = "impact_viewed"
        case sponsorTapped = "sponsor_tapped"
        case campaignViewed = "campaign_viewed"
        case challengeJoined = "challenge_joined"
        case rewardViewed = "reward_viewed"
        case notificationsEnabled = "notifications_enabled"
        case notificationsDisabled = "notifications_disabled"
        case donationStarted = "donation_started"
        case donationCompleted = "donation_completed"
        case sponsorConversion = "sponsor_conversion"
    }
    
    // MARK: - Log Event
    
    func logEvent(_ event: Event, parameters: [String: Any]? = nil) {
        Analytics.logEvent(event.rawValue, parameters: parameters)
    }
    
    func setUserProperty(_ value: String?, forName name: String) {
        Analytics.setUserProperty(value, forName: name)
    }
    
    func setUserId(_ uid: String?) {
        Analytics.setUserID(uid)
    }
}
