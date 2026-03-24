import SwiftUI

/// Card displaying a walking challenge with join action
struct ChallengeCard: View {
    let challenge: Challenge
    var onJoin: () -> Void = {}
    
    var body: some View {
        BTCard {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Image(systemName: challengeIcon)
                        .font(.title3)
                        .foregroundColor(BTColors.warmAccent)
                    
                    VStack(alignment: .leading, spacing: 2) {
                        Text(challenge.title)
                            .font(BTFonts.bodyBold())
                            .foregroundColor(BTColors.textPrimary)
                        Text(challengeTypeLabel)
                            .font(BTFonts.footnote())
                            .foregroundColor(BTColors.textSecondary)
                    }
                    
                    Spacer()
                    
                    VStack(alignment: .trailing, spacing: 2) {
                        HStack(spacing: 4) {
                            Image(systemName: "tree.fill")
                                .font(.caption)
                            Text("+\(challenge.treesOnCompletion)")
                                .font(BTFonts.captionBold())
                        }
                        .foregroundColor(BTColors.primaryGreen)
                    }
                }
                
                Text(challenge.description)
                    .font(BTFonts.caption())
                    .foregroundColor(BTColors.textSecondary)
                
                HStack {
                    Text("Goal: \(challenge.stepGoal.formatted()) steps")
                        .font(BTFonts.caption())
                        .foregroundColor(BTColors.textSecondary)
                    
                    Spacer()
                    
                    BTButton(title: "Join", style: .secondary) {
                        onJoin()
                    }
                    .frame(width: 80)
                }
            }
        }
    }
    
    private var challengeIcon: String {
        switch challenge.type {
        case .daily: return "sun.max.fill"
        case .weekly: return "calendar.circle.fill"
        case .streak: return "flame.fill"
        case .cumulative: return "chart.line.uptrend.xyaxis"
        }
    }
    
    private var challengeTypeLabel: String {
        switch challenge.type {
        case .daily: return "Daily Challenge"
        case .weekly: return "Weekly Challenge"
        case .streak: return "\(challenge.durationDays)-Day Streak"
        case .cumulative: return "Cumulative"
        }
    }
}

#Preview {
    VStack(spacing: 16) {
        ChallengeCard(challenge: Challenge.mockChallenges[0])
        ChallengeCard(challenge: Challenge.mockChallenges[1])
    }
    .padding()
    .background(BTColors.background)
}
