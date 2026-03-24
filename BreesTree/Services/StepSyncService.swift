import Foundation
import Combine

/// Orchestrates step data flow: HealthKit -> local processing -> Firestore
/// Handles tree credit calculation and streak tracking
final class StepSyncService: ObservableObject {
    static let shared = StepSyncService()
    
    private let healthKit = HealthKitManager.shared
    private let firestore = FirestoreManager.shared
    private let analytics = AnalyticsManager.shared
    
    @Published var isSyncing: Bool = false
    @Published var lastSyncError: String?
    
    private init() {}
    
    // MARK: - Sync Today's Steps
    
    func syncTodaySteps(uid: String) async {
        await MainActor.run { isSyncing = true }
        
        do {
            let steps = try await healthKit.fetchTodaySteps()
            let record = buildStepRecord(steps: steps, date: Date())
            
            try await firestore.saveStepRecord(record, uid: uid)
            
            analytics.logEvent(.stepsSynced, parameters: [
                "step_count": steps,
                "credits_earned": record.treeCreditsEarned
            ])
            
            await MainActor.run {
                isSyncing = false
                lastSyncError = nil
            }
            
            print("[StepSync] Synced \(steps) steps, \(record.treeCreditsEarned) credits")
            
        } catch {
            await MainActor.run {
                isSyncing = false
                lastSyncError = error.localizedDescription
            }
            print("[StepSync] Sync error: \(error.localizedDescription)")
        }
    }
    
    // MARK: - Batch Sync (past N days)
    
    func syncPastDays(_ days: Int, uid: String) async {
        await MainActor.run { isSyncing = true }
        
        do {
            let dailySteps = try await healthKit.fetchDailySteps(days: days)
            
            for (date, steps) in dailySteps {
                let record = buildStepRecord(steps: steps, date: date)
                try await firestore.saveStepRecord(record, uid: uid)
            }
            
            await MainActor.run {
                isSyncing = false
                lastSyncError = nil
            }
            
            print("[StepSync] Backfilled \(dailySteps.count) days of step data")
            
        } catch {
            await MainActor.run {
                isSyncing = false
                lastSyncError = error.localizedDescription
            }
            print("[StepSync] Backfill error: \(error.localizedDescription)")
        }
    }
    
    // MARK: - Tree Credit Calculation
    
    func calculateTreeCredits(steps: Int) -> Double {
        Double(steps) / Double(BTConstants.stepsPerTreeCredit)
    }
    
    func checkForNewTree(totalCredits: Double, treesAlreadyPlanted: Int) -> Bool {
        Int(totalCredits) > treesAlreadyPlanted
    }
    
    // MARK: - Streak Calculation
    
    func calculateStreak(records: [StepRecord], dailyGoal: Int) -> Int {
        let sorted = records.sorted { $0.date > $1.date }
        var streak = 0
        let calendar = Calendar.current
        
        for (index, record) in sorted.enumerated() {
            if index > 0 {
                let previousDate = sorted[index - 1].date
                let daysBetween = calendar.dateComponents([.day], from: calendar.startOfDay(for: record.date), to: calendar.startOfDay(for: previousDate)).day ?? 0
                if daysBetween != 1 {
                    break
                }
            }
            
            if record.stepCount >= dailyGoal {
                streak += 1
            } else {
                if index == 0 && calendar.isDateInToday(record.date) {
                    continue
                }
                break
            }
        }
        
        return streak
    }
    
    // MARK: - CO2 Estimate
    
    func estimatedCO2Offset(trees: Int) -> Double {
        Double(trees) * BTConstants.co2OffsetPerTreeKg
    }
    
    // MARK: - Private Helpers
    
    private func buildStepRecord(steps: Int, date: Date) -> StepRecord {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        let dateId = formatter.string(from: date)
        
        return StepRecord(
            id: dateId,
            date: date,
            stepCount: steps,
            goalMet: steps >= BTConstants.defaultDailyStepGoal,
            treeCreditsEarned: calculateTreeCredits(steps: steps),
            syncedAt: Date()
        )
    }
}
