import Foundation

/// Walking challenge stored at `challenges/{challengeId}`
struct Challenge: Codable, Identifiable {
    var id: String
    var title: String
    var description: String
    var type: ChallengeType
    var stepGoal: Int
    var durationDays: Int
    var rewardId: String?               // linked reward on completion
    var treesOnCompletion: Int          // trees earned for finishing
    var sponsorId: String?
    var isActive: Bool
    var startDate: Date
    var endDate: Date
    
    enum ChallengeType: String, Codable {
        case daily          // hit X steps in one day
        case weekly         // hit X steps in a week
        case streak         // maintain streak for N days
        case cumulative     // accumulate X total steps
    }
    
    // MARK: - Mock Data
    /// ⚠️ MOCK DATA — for development/preview only
    static var mockChallenges: [Challenge] {
        [
            Challenge(
                id: "chal-001",
                title: "10K Day",
                description: "Walk 10,000 steps in a single day.",
                type: .daily,
                stepGoal: 10_000,
                durationDays: 1,
                rewardId: "reward-001",
                treesOnCompletion: 1,
                sponsorId: nil,
                isActive: true,
                startDate: Date(),
                endDate: Calendar.current.date(byAdding: .day, value: 1, to: Date())!
            ),
            Challenge(
                id: "chal-002",
                title: "Week Warrior",
                description: "Walk 50,000 steps in one week.",
                type: .weekly,
                stepGoal: 50_000,
                durationDays: 7,
                rewardId: "reward-002",
                treesOnCompletion: 3,
                sponsorId: "sponsor-002",
                isActive: true,
                startDate: Date(),
                endDate: Calendar.current.date(byAdding: .day, value: 7, to: Date())!
            ),
            Challenge(
                id: "chal-003",
                title: "Consistency King",
                description: "Meet your daily goal for 14 consecutive days.",
                type: .streak,
                stepGoal: 8_000,
                durationDays: 14,
                rewardId: nil,
                treesOnCompletion: 5,
                sponsorId: nil,
                isActive: true,
                startDate: Date(),
                endDate: Calendar.current.date(byAdding: .day, value: 14, to: Date())!
            )
        ]
    }
}
