import SwiftUI

/// Impact page — lifetime stats, CO2 offset, breakdown by source
struct ImpactView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    @StateObject private var viewModel = ImpactViewModel()
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    BTCard {
                        VStack(spacing: 8) {
                            Image(systemName: "tree.fill")
                                .font(.system(size: 40))
                                .foregroundColor(BTColors.primaryGreen)
                            Text("\(viewModel.totalTreesPlanted)")
                                .font(BTFonts.statLarge())
                                .foregroundColor(BTColors.textPrimary)
                            Text("Trees Planted")
                                .font(BTFonts.bodyBold())
                                .foregroundColor(BTColors.textSecondary)
                        }
                        .frame(maxWidth: .infinity)
                    }
                    
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                        ImpactStatCard(icon: "figure.walk", value: viewModel.lifetimeSteps.formatted(), label: "Lifetime Steps", color: BTColors.primaryGreen)
                        ImpactStatCard(icon: "wind", value: viewModel.co2OffsetFormatted, label: "CO2 Offset (est.)", color: BTColors.skyBlue)
                        ImpactStatCard(icon: "map.fill", value: String(format: "%.1f mi", viewModel.lifetimeMiles), label: "Distance Walked", color: BTColors.softBrown)
                        ImpactStatCard(icon: "calendar", value: "\(authViewModel.currentUser?.joinedDate.daysSince ?? 0)", label: "Days Active", color: BTColors.warmAccent)
                    }
                    
                    BTCard {
                        VStack(alignment: .leading, spacing: 16) {
                            Text("Impact Breakdown")
                                .font(BTFonts.title3())
                                .foregroundColor(BTColors.textPrimary)
                            SourceRow(icon: "figure.walk", label: "Earned by Walking", count: viewModel.stepsEarnedTrees, color: BTColors.primaryGreen)
                            SourceRow(icon: "building.2.fill", label: "Sponsor Funded", count: viewModel.sponsorFundedTrees, color: BTColors.warmAccent)
                            SourceRow(icon: "heart.fill", label: "Your Donations", count: viewModel.userDonatedTrees, color: BTColors.skyBlue)
                        }
                    }
                    
                    Text("CO2 estimates are approximate, based on an average of \(Int(BTConstants.co2OffsetPerTreeKg)) kg offset per tree per year. Actual impact varies by species, location, and age.")
                        .font(BTFonts.footnote())
                        .foregroundColor(BTColors.textSecondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, BTConstants.defaultPadding)
                }
                .padding(.horizontal, BTConstants.defaultPadding)
                .padding(.top, 8)
            }
            .background(BTColors.background)
            .navigationTitle("Your Impact")
        }
        .task {
            if let uid = authViewModel.currentUser?.id {
                await viewModel.loadImpact(uid: uid)
            }
        }
    }
}

private struct ImpactStatCard: View {
    let icon: String
    let value: String
    let label: String
    let color: Color
    
    var body: some View {
        BTCard {
            VStack(spacing: 8) {
                Image(systemName: icon)
                    .font(.title3)
                    .foregroundColor(color)
                Text(value)
                    .font(BTFonts.statSmall())
                    .foregroundColor(BTColors.textPrimary)
                    .minimumScaleFactor(0.7)
                    .lineLimit(1)
                Text(label)
                    .font(BTFonts.footnote())
                    .foregroundColor(BTColors.textSecondary)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
        }
    }
}

private struct SourceRow: View {
    let icon: String
    let label: String
    let count: Int
    let color: Color
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(color)
                .frame(width: 30)
            Text(label)
                .font(BTFonts.body())
                .foregroundColor(BTColors.textPrimary)
            Spacer()
            Text("\(count) trees")
                .font(BTFonts.bodyBold())
                .foregroundColor(color)
        }
    }
}

#Preview {
    ImpactView()
        .environmentObject(AuthViewModel())
}
