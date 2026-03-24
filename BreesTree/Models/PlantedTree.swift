import Foundation

/// Represents a tree planted by the user, stored at `users/{uid}/trees/{treeId}`
struct PlantedTree: Codable, Identifiable {
    var id: String
    var species: String                 // e.g. "Oak", "Pine", "Maple"
    var datePlanted: Date
    var source: TreeSource
    var sponsorId: String?              // nil if user-funded or step-earned
    var sponsorName: String?
    var campaignId: String?
    var co2OffsetKg: Double             // estimated annual CO2 offset in kg
    var imageAssetName: String?         // local asset or remote URL
    
    enum TreeSource: String, Codable {
        case stepsEarned        // earned via walking credits
        case sponsorFunded      // funded by a sponsor campaign
        case userDonation       // user paid directly
    }
    
    // MARK: - Mock Data
    /// ⚠️ MOCK DATA — for development/preview only
    static var mockTrees: [PlantedTree] {
        [
            PlantedTree(
                id: "tree-001",
                species: "Coast Redwood",
                datePlanted: Calendar.current.date(byAdding: .day, value: -30, to: Date())!,
                source: .stepsEarned,
                sponsorId: nil,
                sponsorName: nil,
                campaignId: nil,
                co2OffsetKg: 22.0,
                imageAssetName: "tree_redwood"
            ),
            PlantedTree(
                id: "tree-002",
                species: "Sugar Maple",
                datePlanted: Calendar.current.date(byAdding: .day, value: -20, to: Date())!,
                source: .sponsorFunded,
                sponsorId: "sponsor-001",
                sponsorName: "Green Valley Co-op",
                campaignId: "camp-001",
                co2OffsetKg: 18.0,
                imageAssetName: "tree_maple"
            ),
            PlantedTree(
                id: "tree-003",
                species: "White Oak",
                datePlanted: Calendar.current.date(byAdding: .day, value: -5, to: Date())!,
                source: .userDonation,
                sponsorId: nil,
                sponsorName: nil,
                campaignId: nil,
                co2OffsetKg: 20.0,
                imageAssetName: "tree_oak"
            )
        ]
    }
}
