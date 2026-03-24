import Foundation

/// Sponsor campaign stored at `campaigns/{campaignId}`
struct Campaign: Codable, Identifiable {
    var id: String
    var sponsorId: String
    var sponsorName: String
    var title: String
    var description: String
    var imageAssetName: String?
    var startDate: Date
    var endDate: Date
    var stepGoal: Int                   // total community steps to unlock
    var currentSteps: Int               // community progress
    var treesPromised: Int              // trees planted when goal met
    var treesPlanted: Int               // trees actually planted so far
    var isActive: Bool
    
    var progressFraction: Double {
        guard stepGoal > 0 else { return 0 }
        return min(Double(currentSteps) / Double(stepGoal), 1.0)
    }
    
    // MARK: - Mock Data
    /// ⚠️ MOCK DATA — for development/preview only
    static var mockCampaigns: [Campaign] {
        [
            Campaign(
                id: "camp-001",
                sponsorId: "sponsor-001",
                sponsorName: "Green Valley Co-op",
                title: "Spring Steps Challenge",
                description: "Walk 1 million steps as a community and Green Valley plants 100 trees.",
                imageAssetName: "campaign_spring",
                startDate: Calendar.current.date(byAdding: .day, value: -14, to: Date())!,
                endDate: Calendar.current.date(byAdding: .day, value: 16, to: Date())!,
                stepGoal: 1_000_000,
                currentSteps: 672_000,
                treesPromised: 100,
                treesPlanted: 0,
                isActive: true
            ),
            Campaign(
                id: "camp-002",
                sponsorId: "sponsor-002",
                sponsorName: "Horizon Outdoors",
                title: "Trail Month",
                description: "Hit your daily goal for 30 days and Horizon funds 5 trees in your name.",
                imageAssetName: "campaign_trail",
                startDate: Calendar.current.date(byAdding: .day, value: -5, to: Date())!,
                endDate: Calendar.current.date(byAdding: .day, value: 25, to: Date())!,
                stepGoal: 240_000,
                currentSteps: 45_000,
                treesPromised: 5,
                treesPlanted: 0,
                isActive: true
            )
        ]
    }
}
