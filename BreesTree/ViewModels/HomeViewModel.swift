import Foundation
import Combine

/// Manages the home dashboard data
@MainActor
final class HomeViewModel: ObservableObject {
    @Published var todaySteps: Int = 0
    @Published var dailyGoal: Int = BTConstants.defaultDailyStepGoal
    @Published var currentStreak: Int = 0
    @Published var totalTreesPlanted: Int = 0
    @Published var treeProgressFraction: Double = 0.0
    @Published var isLoading: Bool = false
    @Published var isSyncing: Bool = false
    
    private let healthKit = HealthKitManager.shared
    private let stepSync = StepSyncService.shared
    private let firestore = FirestoreManager.shared
    private let analytics = AnalyticsManager.shared
    
    // MARK: - Load Dashboard
    
    func loadDashboard(uid: String) async {
        isLoading = true
        
        isSyncing = true
        await stepSync.syncTodaySteps(uid: uid)
        isSyncing = false
        
        do {
            let steps = try await healthKit.fetchTodaySteps()
            todaySteps = steps
            
            let totalCredits = stepSync.calculateTreeCredits(steps: steps)
            treeProgressFraction = totalCredits - totalCredits.rounded(.down)
            if treeProgressFraction == 0 && totalCredits > 0 {
                treeProgressFraction = 1.0
            }
            
            if let user = try await firestore.fetchUser(uid: uid) {
                dailyGoal = user.dailyStepGoal
                currentStreak = user.currentStreak
                totalTreesPlanted = user.totalTreesPlanted
            }
            
        } catch {
            print("[Home] Dashboard load error: \(error.localizedDescription)")
        }
        
        isLoading = false
    }
    
    // MARK: - Computed
    
    var stepGoalProgress: Double {
        guard dailyGoal > 0 else { return 0 }
        return min(Double(todaySteps) / Double(dailyGoal), 1.0)
    }
    
    var stepsRemaining: Int {
        max(dailyGoal - todaySteps, 0)
    }
    
    var goalMet: Bool {
        todaySteps >= dailyGoal
    }
    
    // MARK: - Mock Load (for previews)
    /// ⚠️ MOCK DATA — for development/preview only
    func loadMockData() {
        todaySteps = 6_742
        dailyGoal = 8_000
        currentStreak = 7
        totalTreesPlanted = 38
        treeProgressFraction = 0.674
    }
}
