import Foundation

/// Manages the Rewards & Sponsors page data
@MainActor
final class RewardsViewModel: ObservableObject {
    @Published var sponsors: [Sponsor] = []
    @Published var campaigns: [Campaign] = []
    @Published var challenges: [Challenge] = []
    @Published var rewards: [Reward] = []
    @Published var isLoading: Bool = false
    
    private let firestore = FirestoreManager.shared
    private let analytics = AnalyticsManager.shared
    
    func loadRewardsData() async {
        isLoading = true
        do {
            async let fetchedSponsors = firestore.fetchSponsors()
            async let fetchedCampaigns = firestore.fetchActiveCampaigns()
            async let fetchedChallenges = firestore.fetchActiveChallenges()
            async let fetchedRewards = firestore.fetchRewards()
            
            sponsors = try await fetchedSponsors
            campaigns = try await fetchedCampaigns
            challenges = try await fetchedChallenges
            rewards = try await fetchedRewards
        } catch {
            print("[Rewards] Load error: \(error.localizedDescription)")
        }
        isLoading = false
    }
    
    func onSponsorTapped(_ sponsor: Sponsor) {
        analytics.logEvent(.sponsorTapped, parameters: ["sponsor_id": sponsor.id])
    }
    
    func onCampaignViewed(_ campaign: Campaign) {
        analytics.logEvent(.campaignViewed, parameters: ["campaign_id": campaign.id])
    }
    
    func onChallengeJoined(_ challenge: Challenge) {
        analytics.logEvent(.challengeJoined, parameters: ["challenge_id": challenge.id])
    }
    
    var localSponsors: [Sponsor] { sponsors.filter { $0.isLocal } }
    var nationalSponsors: [Sponsor] { sponsors.filter { !$0.isLocal } }
    var activeCampaigns: [Campaign] { campaigns.filter { $0.isActive } }
    
    /// ⚠️ MOCK DATA — for development/preview only
    func loadMockData() {
        sponsors = Sponsor.mockSponsors
        campaigns = Campaign.mockCampaigns
        challenges = Challenge.mockChallenges
        rewards = Reward.mockRewards
    }
}
