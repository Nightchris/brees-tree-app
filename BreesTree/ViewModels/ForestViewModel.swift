import Foundation

/// Manages the My Forest screen data
@MainActor
final class ForestViewModel: ObservableObject {
    @Published var plantedTrees: [PlantedTree] = []
    @Published var isLoading: Bool = false
    @Published var selectedTree: PlantedTree?
    
    private let firestore = FirestoreManager.shared
    private let analytics = AnalyticsManager.shared
    
    func loadForest(uid: String) async {
        isLoading = true
        do {
            plantedTrees = try await firestore.fetchPlantedTrees(uid: uid)
            plantedTrees.sort { $0.datePlanted > $1.datePlanted }
        } catch {
            print("[Forest] Load error: \(error.localizedDescription)")
        }
        isLoading = false
        analytics.logEvent(.forestViewed)
    }
    
    var totalTrees: Int { plantedTrees.count }
    var stepsEarnedTrees: Int { plantedTrees.filter { $0.source == .stepsEarned }.count }
    var sponsorFundedTrees: Int { plantedTrees.filter { $0.source == .sponsorFunded }.count }
    var donatedTrees: Int { plantedTrees.filter { $0.source == .userDonation }.count }
    var totalCO2Offset: Double { plantedTrees.reduce(0) { $0 + $1.co2OffsetKg } }
    
    /// ⚠️ MOCK DATA — for development/preview only
    func loadMockData() {
        plantedTrees = PlantedTree.mockTrees
    }
}
