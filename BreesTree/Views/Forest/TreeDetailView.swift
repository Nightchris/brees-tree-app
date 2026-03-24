import SwiftUI

/// Detail sheet for a single planted tree
struct TreeDetailView: View {
    let tree: PlantedTree
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    ZStack {
                        Circle()
                            .fill(sourceColor.opacity(0.15))
                            .frame(width: 140, height: 140)
                        Image(systemName: "tree.fill")
                            .font(.system(size: 64))
                            .foregroundColor(sourceColor)
                    }
                    .padding(.top, 16)
                    
                    Text(tree.species)
                        .font(BTFonts.title())
                        .foregroundColor(BTColors.textPrimary)
                    
                    VStack(spacing: 16) {
                        DetailRow(label: "Planted", value: tree.datePlanted.formattedMedium)
                        DetailRow(label: "Source", value: sourceLabel)
                        if let sponsorName = tree.sponsorName {
                            DetailRow(label: "Sponsor", value: sponsorName)
                        }
                        DetailRow(label: "Est. CO2 Offset", value: String(format: "%.0f kg/year", tree.co2OffsetKg))
                    }
                    .padding()
                    .background(BTColors.cardBackground)
                    .cornerRadius(BTConstants.cardCornerRadius)
                    .padding(.horizontal, BTConstants.defaultPadding)
                    
                    Spacer()
                }
            }
            .background(BTColors.background)
            .navigationTitle("Tree Details")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                        .foregroundColor(BTColors.primaryGreen)
                }
            }
        }
    }
    
    private var sourceLabel: String {
        switch tree.source {
        case .stepsEarned: return "Earned by walking"
        case .sponsorFunded: return "Sponsor funded"
        case .userDonation: return "Your donation"
        }
    }
    
    private var sourceColor: Color {
        switch tree.source {
        case .stepsEarned: return BTColors.primaryGreen
        case .sponsorFunded: return BTColors.warmAccent
        case .userDonation: return BTColors.skyBlue
        }
    }
}

private struct DetailRow: View {
    let label: String
    let value: String
    
    var body: some View {
        HStack {
            Text(label)
                .font(BTFonts.body())
                .foregroundColor(BTColors.textSecondary)
            Spacer()
            Text(value)
                .font(BTFonts.bodyBold())
                .foregroundColor(BTColors.textPrimary)
        }
    }
}

#Preview {
    TreeDetailView(tree: PlantedTree.mockTrees[0])
}
