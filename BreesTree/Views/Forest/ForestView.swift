import SwiftUI

/// My Forest — visual grid of planted trees with stats
struct ForestView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    @StateObject private var viewModel = ForestViewModel()
    @State private var selectedTree: PlantedTree?
    
    private let columns = [
        GridItem(.adaptive(minimum: 100, maximum: 140), spacing: 16)
    ]
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    HStack(spacing: 16) {
                        ForestStatBadge(value: "\(viewModel.totalTrees)", label: "Total", color: BTColors.primaryGreen)
                        ForestStatBadge(value: "\(viewModel.stepsEarnedTrees)", label: "Walked", color: BTColors.darkGreen)
                        ForestStatBadge(value: "\(viewModel.sponsorFundedTrees)", label: "Sponsored", color: BTColors.warmAccent)
                        ForestStatBadge(value: "\(viewModel.donatedTrees)", label: "Donated", color: BTColors.skyBlue)
                    }
                    .padding(.horizontal, BTConstants.defaultPadding)
                    
                    BTCard {
                        HStack {
                            Image(systemName: "wind")
                                .font(.title3)
                                .foregroundColor(BTColors.primaryGreen)
                            
                            VStack(alignment: .leading, spacing: 2) {
                                Text("Estimated CO2 Offset")
                                    .font(BTFonts.captionBold())
                                    .foregroundColor(BTColors.textSecondary)
                                Text(String(format: "%.0f kg/year", viewModel.totalCO2Offset))
                                    .font(BTFonts.title3())
                                    .foregroundColor(BTColors.textPrimary)
                            }
                            Spacer()
                        }
                    }
                    .padding(.horizontal, BTConstants.defaultPadding)
                    
                    if viewModel.isLoading {
                        ProgressView()
                            .tint(BTColors.primaryGreen)
                            .padding(.top, 40)
                    } else if viewModel.plantedTrees.isEmpty {
                        VStack(spacing: 16) {
                            Image(systemName: "leaf.circle")
                                .font(.system(size: 48))
                                .foregroundColor(BTColors.divider)
                            Text("Your forest is empty.\nStart walking to plant your first tree!")
                                .font(BTFonts.body())
                                .foregroundColor(BTColors.textSecondary)
                                .multilineTextAlignment(.center)
                        }
                        .padding(.top, 40)
                    } else {
                        LazyVGrid(columns: columns, spacing: 16) {
                            ForEach(viewModel.plantedTrees) { tree in
                                TreeGridItem(tree: tree)
                                    .onTapGesture { selectedTree = tree }
                            }
                        }
                        .padding(.horizontal, BTConstants.defaultPadding)
                    }
                }
                .padding(.top, 8)
            }
            .background(BTColors.background)
            .navigationTitle("My Forest")
            .sheet(item: $selectedTree) { tree in
                TreeDetailView(tree: tree)
            }
        }
        .task {
            if let uid = authViewModel.currentUser?.id {
                await viewModel.loadForest(uid: uid)
            }
        }
    }
}

private struct TreeGridItem: View {
    let tree: PlantedTree
    
    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                Circle()
                    .fill(sourceColor.opacity(0.15))
                    .frame(width: 70, height: 70)
                Image(systemName: "tree.fill")
                    .font(.system(size: 32))
                    .foregroundColor(sourceColor)
            }
            Text(tree.species)
                .font(BTFonts.caption())
                .foregroundColor(BTColors.textPrimary)
                .lineLimit(1)
            Text(tree.datePlanted.formattedMedium)
                .font(BTFonts.footnote())
                .foregroundColor(BTColors.textSecondary)
        }
        .padding(12)
        .background(BTColors.cardBackground)
        .cornerRadius(BTConstants.cardCornerRadius)
        .shadow(color: .black.opacity(0.03), radius: 4, x: 0, y: 1)
    }
    
    private var sourceColor: Color {
        switch tree.source {
        case .stepsEarned: return BTColors.primaryGreen
        case .sponsorFunded: return BTColors.warmAccent
        case .userDonation: return BTColors.skyBlue
        }
    }
}

private struct ForestStatBadge: View {
    let value: String
    let label: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 4) {
            Text(value)
                .font(BTFonts.statSmall())
                .foregroundColor(color)
            Text(label)
                .font(BTFonts.footnote())
                .foregroundColor(BTColors.textSecondary)
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    ForestView()
        .environmentObject(AuthViewModel())
}
