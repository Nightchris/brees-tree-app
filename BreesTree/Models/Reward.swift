import Foundation

/// Reward catalog item stored at `rewards/{rewardId}`
struct Reward: Codable, Identifiable {
    var id: String
    var title: String
    var description: String
    var iconAssetName: String?
    var type: RewardType
    var requiredTrees: Int?             // trees needed to unlock
    var requiredStreak: Int?            // streak days needed to unlock
    var sponsorId: String?
    var isActive: Bool
    
    enum RewardType: String, Codable {
        case badge              // visual badge/achievement
        case discount           // sponsor discount code
        case treeBonus          // bonus tree credits
        case donation           // sponsor donates on user's behalf
    }
    
    // MARK: - Mock Data
    /// ⚠️ MOCK DATA — for development/preview only
    static var mockRewards: [Reward] {
        [
            Reward(
                id: "reward-001",
                title: "First Steps",
                description: "Earned by completing your first 10K day.",
                iconAssetName: "badge_first_steps",
                type: .badge,
                requiredTrees: nil,
                requiredStreak: nil,
                sponsorId: nil,
                isActive: true
            ),
            Reward(
                id: "reward-002",
                title: "Forest Starter",
                description: "Plant your first 10 trees.",
                iconAssetName: "badge_forest_starter",
                type: .badge,
                requiredTrees: 10,
                requiredStreak: nil,
                sponsorId: nil,
                isActive: true
            ),
            Reward(
                id: "reward-003",
                title: "Horizon 15% Off",
                description: "15% off your next Horizon Outdoors purchase.",
                iconAssetName: "reward_discount",
                type: .discount,
                requiredTrees: nil,
                requiredStreak: 7,
                sponsorId: "sponsor-002",
                isActive: true
            )
        ]
    }
}
