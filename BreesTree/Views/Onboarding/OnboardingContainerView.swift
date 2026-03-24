import SwiftUI

/// Container for the onboarding flow — manages page transitions
struct OnboardingContainerView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    @StateObject private var viewModel = OnboardingViewModel()
    
    var body: some View {
        ZStack {
            BTColors.background
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Page indicator
                HStack(spacing: 8) {
                    ForEach(0..<viewModel.totalPages, id: \.self) { index in
                        Circle()
                            .fill(index == viewModel.currentPage ? BTColors.primaryGreen : BTColors.divider)
                            .frame(width: 8, height: 8)
                            .animation(.easeInOut, value: viewModel.currentPage)
                    }
                }
                .padding(.top, 16)
                
                // Page content
                TabView(selection: $viewModel.currentPage) {
                    WelcomePageView()
                        .tag(0)
                    
                    MissionPageView()
                        .tag(1)
                    
                    HealthPermissionPageView(viewModel: viewModel)
                        .tag(2)
                    
                    SignInPageView()
                        .tag(3)
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
                .animation(.easeInOut, value: viewModel.currentPage)
                
                // Navigation buttons
                HStack(spacing: 16) {
                    if viewModel.currentPage > 0 && viewModel.currentPage < 3 {
                        BTButton(title: "Back", style: .outline) {
                            viewModel.previousPage()
                        }
                    }
                    
                    if viewModel.currentPage < 3 {
                        BTButton(title: "Next", icon: "arrow.right") {
                            viewModel.nextPage()
                        }
                        .disabled(!viewModel.canProceed)
                        .opacity(viewModel.canProceed ? 1.0 : 0.5)
                    }
                }
                .padding(.horizontal, BTConstants.largePadding)
                .padding(.bottom, BTConstants.largePadding)
            }
        }
        .onAppear {
            viewModel.onAppear()
        }
    }
}

#Preview {
    OnboardingContainerView()
        .environmentObject(AuthViewModel())
}
