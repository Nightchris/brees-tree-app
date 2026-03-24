import SwiftUI

/// Rewards & Sponsors page — campaigns, challenges, sponsor listings
struct RewardsView: View {
    @StateObject private var viewModel = RewardsViewModel()
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    if viewModel.isLoading {
                        ProgressView()
                            .tint(BTColors.primaryGreen)
                            .padding(.top, 40)
                    } else {
                        if !viewModel.activeCampaigns.isEmpty {
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Active Campaigns")
                                    .font(BTFonts.title3())
                                    .foregroundColor(BTColors.textPrimary)
                                    .padding(.horizontal, BTConstants.defaultPadding)
                                
                                ForEach(viewModel.activeCampaigns) { campaign in
                                    CampaignCardView(campaign: campaign)
                                        .onAppear { viewModel.onCampaignViewed(campaign) }
                                }
                                .padding(.horizontal, BTConstants.defaultPadding)
                            }
                        }
                        
                        if !viewModel.challenges.isEmpty {
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Challenges")
                                    .font(BTFonts.title3())
                                    .foregroundColor(BTColors.textPrimary)
                                    .padding(.horizontal, BTConstants.defaultPadding)
                                
                                ForEach(viewModel.challenges) { challenge in
                                    ChallengeCard(challenge: challenge) {
                                        viewModel.onChallengeJoined(challenge)
                                    }
                                }
                                .padding(.horizontal, BTConstants.defaultPadding)
                            }
                        }
                        
                        if !viewModel.sponsors.isEmpty {
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Our Sponsors")
                                    .font(BTFonts.title3())
                                    .foregroundColor(BTColors.textPrimary)
                                    .padding(.horizontal, BTConstants.defaultPadding)
                                
                                ForEach(viewModel.sponsors) { sponsor in
                                    SponsorCard(sponsor: sponsor) {
                                        viewModel.onSponsorTapped(sponsor)
                                    }
                                }
                                .padding(.horizontal, BTConstants.defaultPadding)
                            }
                        }
                        
                        if !viewModel.rewards.isEmpty {
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Rewards")
                                    .font(BTFonts.title3())
                                    .foregroundColor(BTColors.textPrimary)
                                    .padding(.horizontal, BTConstants.defaultPadding)
                                
                                ForEach(viewModel.rewards) { reward in
                                    RewardRow(reward: reward)
                                }
                                .padding(.horizontal, BTConstants.defaultPadding)
                            }
                        }
                    }
                }
                .padding(.top, 8)
                .padding(.bottom, 24)
            }
            .background(BTColors.background)
            .navigationTitle("Rewards")
        }
        .task {
            await viewModel.loadRewardsData()
        }
    }
}

/// Campaign card with progress bar
private struct CampaignCardView: View {
    let campaign: Campaign
    
    var body: some View {
        BTCard {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(campaign.title)
                            .font(BTFonts.bodyBold())
                            .foregroundColor(BTColors.textPrimary)
                        Text("by \(campaign.sponsorName)")
                            .font(BTFonts.caption())
                            .foregroundColor(BTColors.textSecondary)
                    }
                    Spacer()
                    Image(systemName: "tree.fill")
                        .foregroundColor(BTColors.warmAccent)
                    Text("\(campaign.treesPromised)")
                        .font(BTFonts.bodyBold())
                        .foregroundColor(BTColors.warmAccent)
                }
                
                Text(campaign.description)
                    .font(BTFonts.caption())
                    .foregroundColor(BTColors.textSecondary)
                    .lineLimit(2)
                
                VStack(alignment: .leading, spacing: 4) {
                    GeometryReader { geo in
                        ZStack(alignment: .leading) {
                            RoundedRectangle(cornerRadius: 4)
                                .fill(BTColors.divider)
                                .frame(height: 8)
                            RoundedRectangle(cornerRadius: 4)
                                .fill(BTColors.primaryGreen)
                                .frame(width: geo.size.width * campaign.progressFraction, height: 8)
                                .animation(.spring(), value: campaign.progressFraction)
                        }
                    }
                    .frame(height: 8)
                    
                    HStack {
                        Text("\(Int(campaign.progressFraction * 100))% complete")
                            .font(BTFonts.footnote())
                            .foregroundColor(BTColors.textSecondary)
                        Spacer()
                        Text("Ends \(campaign.endDate.formattedMedium)")
                            .font(BTFonts.footnote())
                            .foregroundColor(BTColors.textSecondary)
                    }
                }
            }
        }
    }
}

/// Reward row item
private struct RewardRow: View {
    let reward: Reward
    
    var body: some View {
        BTCard {
            HStack(spacing: 12) {
                Image(systemName: rewardIcon)
                    .font(.title3)
                    .foregroundColor(rewardColor)
                    .frame(width: 40, height: 40)
                    .background(rewardColor.opacity(0.15))
                    .cornerRadius(10)
                
                VStack(alignment: .leading, spacing: 2) {
                    Text(reward.title)
                        .font(BTFonts.bodyBold())
                        .foregroundColor(BTColors.textPrimary)
                    Text(reward.description)
                        .font(BTFonts.caption())
                        .foregroundColor(BTColors.textSecondary)
                        .lineLimit(2)
                }
                Spacer()
            }
        }
    }
    
    private var rewardIcon: String {
        switch reward.type {
        case .badge: return "rosette"
        case .discount: return "tag.fill"
        case .treeBonus: return "tree.fill"
        case .donation: return "heart.fill"
        }
    }
    
    private var rewardColor: Color {
        switch reward.type {
        case .badge: return BTColors.warmAccent
        case .discount: return BTColors.primaryGreen
        case .treeBonus: return BTColors.darkGreen
        case .donation: return BTColors.skyBlue
        }
    }
}

#Preview {
    RewardsView()
}
