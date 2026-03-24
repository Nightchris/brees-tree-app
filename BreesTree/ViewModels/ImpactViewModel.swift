import Foundation

/// Manages the Impact page data
@MainActor
final class ImpactViewModel: ObservableObject {
    @Published var lifetimeSteps: Int = 0
    @Published var totalTreesPlanted: Int = 0
    @Published var co2OffsetKg: Double = 0.0
    @Published var stepsEarnedTrees: Int = 0
    @Published var sponsorFundedTrees: Int = 0
    @Published var userDonatedTrees: Int = 0
    @Published var isLoading: Bool = false
    
    private let firestore = FirestoreManager.shared
    private let stepSync = StepSyncService.shared
    private let analytics = AnalyticsManager.shared
    
    func loadImpact(uid: String) async {
        isLoading = true
        do {
            if let user = try await firestore.fetchUser(uid: uid) {
                lifetimeSteps = user.lifetimeSteps
                totalTreesPlanted = user.totalTreesPlanted
            }
            let trees = try await firestore.fetchPlantedTrees(uid: uid)
            stepsEarnedTrees = trees.filter { $0.source == .stepsEarned }.count
            sponsorFundedTrees = trees.filter { $0.source == .sponsorFunded }.count
            userDonatedTrees = trees.filter { $0.source == .userDonation }.count
            co2OffsetKg = stepSync.estimatedCO2Offset(trees: trees.count)
        } catch {
            print("[Impact] Load error: \(error.localizedDescription)")
        }
        isLoading = false
        analytics.logEvent(.impactViewed)
    }
    
    var lifetimeMiles: Double {
        Double(lifetimeSteps) * 2.5 / 5280.0
    }
    
    var co2OffsetFormatted: String {
        if co2OffsetKg >= 1000 {
            return String(format: "%.1f tonnes", co2OffsetKg / 1000.0)
        }
        return String(format: "%.0f kg", co2OffsetKg)
    }
    
    /// ⚠️ MOCK DATA — for development/preview only
    func loadMockData() {
        lifetimeSteps = 387_500
        totalTreesPlanted = 38
        stepsEarnedTrees = 25
        sponsorFundedTrees = 10
        userDonatedTrees = 3
        co2OffsetKg = 836.0
    }
}
