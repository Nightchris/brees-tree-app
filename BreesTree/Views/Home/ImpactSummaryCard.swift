import SwiftUI

/// Compact card showing total trees planted
struct ImpactSummaryCard: View {
    let treesPlanted: Int
    
    var body: some View {
        BTCard {
            VStack(spacing: 8) {
                Image(systemName: "tree.fill")
                    .font(.title2)
                    .foregroundColor(BTColors.primaryGreen)
                
                Text("\(treesPlanted)")
                    .font(BTFonts.statMedium())
                    .foregroundColor(BTColors.textPrimary)
                
                Text("Trees Planted")
                    .font(BTFonts.captionBold())
                    .foregroundColor(BTColors.textSecondary)
            }
            .frame(maxWidth: .infinity)
        }
    }
}

#Preview {
    ImpactSummaryCard(treesPlanted: 38)
        .frame(width: 170)
        .padding()
        .background(BTColors.background)
}
