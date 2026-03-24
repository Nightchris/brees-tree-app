import SwiftUI

/// Compact card showing the current walking streak
struct StreakCard: View {
    let streak: Int
    
    var body: some View {
        BTCard {
            VStack(spacing: 8) {
                Image(systemName: "flame.fill")
                    .font(.title2)
                    .foregroundColor(BTColors.warmAccent)
                
                Text("\(streak)")
                    .font(BTFonts.statMedium())
                    .foregroundColor(BTColors.textPrimary)
                
                Text("Day Streak")
                    .font(BTFonts.captionBold())
                    .foregroundColor(BTColors.textSecondary)
            }
            .frame(maxWidth: .infinity)
        }
    }
}

#Preview {
    StreakCard(streak: 7)
        .frame(width: 170)
        .padding()
        .background(BTColors.background)
}
