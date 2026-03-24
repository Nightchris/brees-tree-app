import Foundation
import FirebaseFirestore

/// Manages all Firestore CRUD operations
final class FirestoreManager: ObservableObject {
    static let shared = FirestoreManager()
    
    private let db = Firestore.firestore()
    
    private init() {}
    
    // MARK: - User Profile
    
    func saveUser(_ user: BTUser) async throws {
        try db.collection("users").document(user.id).setData(from: user, merge: true)
    }
    
    func fetchUser(uid: String) async throws -> BTUser? {
        let document = try await db.collection("users").document(uid).getDocument()
        guard document.exists else { return nil }
        return try document.data(as: BTUser.self)
    }
    
    func updateUser(uid: String, fields: [String: Any]) async throws {
        try await db.collection("users").document(uid).updateData(fields)
    }
    
    // MARK: - Step Records
    
    func saveStepRecord(_ record: StepRecord, uid: String) async throws {
        try db.collection("users").document(uid)
            .collection("steps").document(record.id)
            .setData(from: record, merge: true)
    }
    
    func fetchStepRecords(uid: String, from startDate: Date, to endDate: Date) async throws -> [StepRecord] {
        let snapshot = try await db.collection("users").document(uid)
            .collection("steps")
            .whereField("date", isGreaterThanOrEqualTo: startDate)
            .whereField("date", isLessThanOrEqualTo: endDate)
            .order(by: "date", descending: true)
            .getDocuments()
        
        return snapshot.documents.compactMap { doc in
            try? doc.data(as: StepRecord.self)
        }
    }
    
    // MARK: - Planted Trees
    
    func savePlantedTree(_ tree: PlantedTree, uid: String) async throws {
        try db.collection("users").document(uid)
            .collection("trees").document(tree.id)
            .setData(from: tree)
    }
    
    func fetchPlantedTrees(uid: String) async throws -> [PlantedTree] {
        let snapshot = try await db.collection("users").document(uid)
            .collection("trees")
            .order(by: "datePlanted", descending: true)
            .getDocuments()
        
        return snapshot.documents.compactMap { doc in
            try? doc.data(as: PlantedTree.self)
        }
    }
    
    // MARK: - Sponsors
    
    func fetchSponsors() async throws -> [Sponsor] {
        let snapshot = try await db.collection("sponsors")
            .whereField("isActive", isEqualTo: true)
            .getDocuments()
        
        return snapshot.documents.compactMap { doc in
            try? doc.data(as: Sponsor.self)
        }
    }
    
    // MARK: - Campaigns
    
    func fetchActiveCampaigns() async throws -> [Campaign] {
        let snapshot = try await db.collection("campaigns")
            .whereField("isActive", isEqualTo: true)
            .order(by: "endDate")
            .getDocuments()
        
        return snapshot.documents.compactMap { doc in
            try? doc.data(as: Campaign.self)
        }
    }
    
    // MARK: - Challenges
    
    func fetchActiveChallenges() async throws -> [Challenge] {
        let snapshot = try await db.collection("challenges")
            .whereField("isActive", isEqualTo: true)
            .getDocuments()
        
        return snapshot.documents.compactMap { doc in
            try? doc.data(as: Challenge.self)
        }
    }
    
    // MARK: - Rewards
    
    func fetchRewards() async throws -> [Reward] {
        let snapshot = try await db.collection("rewards")
            .whereField("isActive", isEqualTo: true)
            .getDocuments()
        
        return snapshot.documents.compactMap { doc in
            try? doc.data(as: Reward.self)
        }
    }
}
