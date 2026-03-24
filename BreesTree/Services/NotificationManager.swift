import Foundation
import UserNotifications

/// Manages local push notifications for daily reminders and milestone alerts
final class NotificationManager: ObservableObject {
    static let shared = NotificationManager()
    
    @Published var isAuthorized: Bool = false
    
    private let center = UNUserNotificationCenter.current()
    
    private init() {}
    
    // MARK: - Authorization
    
    func requestAuthorization() async throws -> Bool {
        let granted = try await center.requestAuthorization(options: [.alert, .sound, .badge])
        await MainActor.run {
            self.isAuthorized = granted
        }
        return granted
    }
    
    func checkAuthorizationStatus() async {
        let settings = await center.notificationSettings()
        await MainActor.run {
            self.isAuthorized = settings.authorizationStatus == .authorized
        }
    }
    
    // MARK: - Daily Walking Reminder
    
    func scheduleDailyReminder() {
        let content = UNMutableNotificationContent()
        content.title = "Time for a Walk"
        content.body = "Your trees are counting on you! Get some steps in today."
        content.sound = .default
        content.categoryIdentifier = "DAILY_REMINDER"
        
        var dateComponents = DateComponents()
        dateComponents.hour = BTConstants.dailyReminderHour
        dateComponents.minute = BTConstants.dailyReminderMinute
        
        let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
        let request = UNNotificationRequest(
            identifier: "daily_walking_reminder",
            content: content,
            trigger: trigger
        )
        
        center.add(request) { error in
            if let error = error {
                print("[Notifications] Failed to schedule daily reminder: \(error.localizedDescription)")
            } else {
                print("[Notifications] Daily reminder scheduled at \(BTConstants.dailyReminderHour):00")
            }
        }
    }
    
    func cancelDailyReminder() {
        center.removePendingNotificationRequests(withIdentifiers: ["daily_walking_reminder"])
        print("[Notifications] Daily reminder cancelled")
    }
    
    // MARK: - Milestone Alerts
    
    func notifyTreePlanted(treeNumber: Int, species: String) {
        let content = UNMutableNotificationContent()
        content.title = "New Tree Planted!"
        content.body = "You just planted tree #\(treeNumber) — a \(species). Keep walking!"
        content.sound = .default
        
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 1, repeats: false)
        let request = UNNotificationRequest(
            identifier: "tree_planted_\(treeNumber)",
            content: content,
            trigger: trigger
        )
        center.add(request)
    }
    
    func notifyStreakMilestone(days: Int) {
        let content = UNMutableNotificationContent()
        content.title = "\(days)-Day Streak!"
        content.body = "You've met your step goal for \(days) days in a row. Amazing!"
        content.sound = .default
        
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 1, repeats: false)
        let request = UNNotificationRequest(
            identifier: "streak_\(days)",
            content: content,
            trigger: trigger
        )
        center.add(request)
    }
    
    func notifyGoalReached(steps: Int) {
        let content = UNMutableNotificationContent()
        content.title = "Goal Reached!"
        content.body = "You hit \(steps.formatted()) steps today. Your forest thanks you."
        content.sound = .default
        
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 1, repeats: false)
        let request = UNNotificationRequest(
            identifier: "goal_reached_\(Date().timeIntervalSince1970)",
            content: content,
            trigger: trigger
        )
        center.add(request)
    }
    
    // MARK: - Clear All
    
    func removeAllNotifications() {
        center.removeAllPendingNotificationRequests()
        center.removeAllDeliveredNotifications()
        print("[Notifications] All notifications cleared")
    }
}
