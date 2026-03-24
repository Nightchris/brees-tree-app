import Foundation

/// Sponsor entity stored at `sponsors/{sponsorId}`
struct Sponsor: Codable, Identifiable {
    var id: String
    var name: String
    var description: String
    var logoAssetName: String?
    var websiteURL: String?
    var isLocal: Bool                   // local vs national sponsor
    var isActive: Bool
    var totalTreesFunded: Int
    var joinedDate: Date
    
    // MARK: - Mock Data
    /// ⚠️ MOCK DATA — for development/preview only
    static var mockSponsors: [Sponsor] {
        [
            Sponsor(
                id: "sponsor-001",
                name: "Green Valley Co-op",
                description: "A local organic grocery supporting community reforestation.",
                logoAssetName: "logo_greenvalley",
                websiteURL: "https://example.com/greenvalley",
                isLocal: true,
                isActive: true,
                totalTreesFunded: 1200,
                joinedDate: Calendar.current.date(byAdding: .month, value: -6, to: Date())!
            ),
            Sponsor(
                id: "sponsor-002",
                name: "Horizon Outdoors",
                description: "National outdoor gear brand committed to planting one tree per purchase.",
                logoAssetName: "logo_horizon",
                websiteURL: "https://example.com/horizon",
                isLocal: false,
                isActive: true,
                totalTreesFunded: 15000,
                joinedDate: Calendar.current.date(byAdding: .month, value: -12, to: Date())!
            )
        ]
    }
}
