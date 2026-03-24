import Foundation

/// Daily step record stored at `users/{uid}/steps/{yyyy-MM-dd}`
struct StepRecord: Codable, Identifiable {
    var id: String                      // date string "yyyy-MM-dd"
    var date: Date
    var stepCount: Int
    var goalMet: Bool
    var treeCreditsEarned: Double       // fractional credits (steps / stepsPerCredit)
    var syncedAt: Date                  // last HealthKit sync timestamp
    
    // MARK: - Mock Data
    /// ⚠️ MOCK DATA — for development/preview only
    static var mockWeek: [StepRecord] {
        let calendar = Calendar.current
        return (0..<7).map { daysAgo in
            let date = calendar.date(byAdding: .day, value: -daysAgo, to: Date())!
            let steps = Int.random(in: 5000...14000)
            let formatter = DateFormatter()
            formatter.dateFormat = "yyyy-MM-dd"
            return StepRecord(
                id: formatter.string(from: date),
                date: date,
                stepCount: steps,
                goalMet: steps >= 8000,
                treeCreditsEarned: Double(steps) / 10000.0,
                syncedAt: Date()
            )
        }
    }
}
