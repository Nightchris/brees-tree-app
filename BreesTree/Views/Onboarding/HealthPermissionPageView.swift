import SwiftUI

/// Onboarding page 3: Request HealthKit permission
struct HealthPermissionPageView: View {
    @ObservedObject var viewModel: OnboardingViewModel
    
    var body: some View {
        VStack(spacing: 32) {
            Spacer()
            
            ZStack {
                Circle()
                    .fill(BTColors.skyBlue.opacity(0.2))
                    .frame(width: 150, height: 150)
                
                Image(systemName: "heart.text.square.fill")
                    .font(.system(size: 64))
                    .foregroundColor(BTColors.primaryGreen)
            }
            
            VStack(spacing: 12) {
                Text("Connect Apple Health")
                    .font(BTFonts.title())
                    .foregroundColor(BTColors.textPrimary)
                
                Text("We need access to your step count to track your walking progress and earn tree credits.\n\nWe only read step data. We never write to or modify your health records.")
                    .font(BTFonts.body())
                    .foregroundColor(BTColors.textSecondary)
                    .multilineTextAlignment(.center)
                    .lineSpacing(4)
            }
            
            if viewModel.healthKitGranted {
                HStack(spacing: 8) {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(BTColors.success)
                    Text("Health access granted")
                        .font(BTFonts.bodyBold())
                        .foregroundColor(BTColors.success)
                }
                .padding()
            } else {
                BTButton(
                    title: "Allow Step Access",
                    icon: "heart.fill",
                    isLoading: viewModel.isRequestingHealth
                ) {
                    Task {
                        await viewModel.requestHealthPermission()
                    }
                }
                .padding(.horizontal, BTConstants.largePadding)
            }
            
            Spacer()
            Spacer()
        }
        .padding(.horizontal, BTConstants.largePadding)
    }
}

#Preview {
    HealthPermissionPageView(viewModel: OnboardingViewModel())
        .background(BTColors.background)
}
