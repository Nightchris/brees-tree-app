import Foundation

/// App-wide constants and thresholds
enum BTConstants {
    // MARK: - Step Conversion
    static let stepsPerTreeCredit: Int = 10_000
    static let defaultDailyStepGoal: Int = 8_000
    
    // MARK: - Environmental Estimates
    /// Estimated annual CO2 offset per tree in kilograms
    static let co2OffsetPerTreeKg: Double = 22.0
    
    // MARK: - UI
    static let cardCornerRadius: CGFloat = 16.0
    static let buttonCornerRadius: CGFloat = 12.0
    static let defaultPadding: CGFloat = 16.0
    static let smallPadding: CGFloat = 8.0
    static let largePadding: CGFloat = 24.0
    
    // MARK: - Animation
    static let defaultAnimationDuration: Double = 0.3
    static let springResponse: Double = 0.5
    static let springDamping: Double = 0.7
    
    // MARK: - Notifications
    static let dailyReminderHour: Int = 18          // 6 PM
    static let dailyReminderMinute: Int = 0
    
    // MARK: - HealthKit Sync
    static let stepSyncIntervalMinutes: Int = 15
    
    // MARK: - Onboarding
    static let onboardingPageCount: Int = 4
}
