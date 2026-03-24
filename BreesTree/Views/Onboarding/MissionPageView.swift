import SwiftUI

/// Onboarding page 2: Mission explanation
struct MissionPageView: View {
    var body: some View {
        VStack(spacing: 32) {
            Spacer()
            
            VStack(spacing: 24) {
                Text("How It Works")
                    .font(BTFonts.title())
                    .foregroundColor(BTColors.textPrimary)
                
                VStack(spacing: 20) {
                    MissionStep(
                        icon: "figure.walk",
                        title: "Walk",
                        description: "Your daily steps are tracked through Apple Health."
                    )
                    
                    MissionStep(
                        icon: "leaf.fill",
                        title: "Earn Credits",
                        description: "Every 10,000 steps earns a tree-planting credit."
                    )
                    
                    MissionStep(
                        icon: "tree.fill",
                        title: "Plant Trees",
                        description: "Credits fund real trees through our partners and sponsors."
                    )
                    
                    MissionStep(
                        icon: "globe.americas.fill",
                        title: "Track Impact",
                        description: "Watch your forest grow and see your environmental impact."
                    )
                }
            }
            
            Spacer()
            Spacer()
        }
        .padding(.horizontal, BTConstants.largePadding)
    }
}

private struct MissionStep: View {
    let icon: String
    let title: String
    let description: String
    
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(BTColors.primaryGreen)
                .frame(width: 44, height: 44)
                .background(BTColors.lightGreen.opacity(0.3))
                .cornerRadius(12)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(BTFonts.bodyBold())
                    .foregroundColor(BTColors.textPrimary)
                
                Text(description)
                    .font(BTFonts.caption())
                    .foregroundColor(BTColors.textSecondary)
                    .lineLimit(2)
            }
            
            Spacer()
        }
    }
}

#Preview {
    MissionPageView()
        .background(BTColors.background)
}
