import SwiftUI

/// Onboarding page 1: Welcome
struct WelcomePageView: View {
    var body: some View {
        VStack(spacing: 32) {
            Spacer()
            
            ZStack {
                Circle()
                    .fill(BTColors.lightGreen.opacity(0.3))
                    .frame(width: 180, height: 180)
                
                Image(systemName: "tree.fill")
                    .font(.system(size: 80))
                    .foregroundColor(BTColors.primaryGreen)
            }
            
            VStack(spacing: 12) {
                Text("Bree's Tree")
                    .font(BTFonts.largeTitle())
                    .foregroundColor(BTColors.textPrimary)
                
                Text("Walk more. Plant trees.\nMake a difference.")
                    .font(BTFonts.body())
                    .foregroundColor(BTColors.textSecondary)
                    .multilineTextAlignment(.center)
                    .lineSpacing(4)
            }
            
            Spacer()
            Spacer()
        }
        .padding(.horizontal, BTConstants.largePadding)
    }
}

#Preview {
    WelcomePageView()
        .background(BTColors.background)
}
