import SwiftUI
import AuthenticationServices

/// Onboarding page 4: Sign in with Apple
struct SignInPageView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    
    var body: some View {
        VStack(spacing: 32) {
            Spacer()
            
            ZStack {
                Circle()
                    .fill(BTColors.lightGreen.opacity(0.3))
                    .frame(width: 150, height: 150)
                
                Image(systemName: "person.crop.circle.badge.checkmark")
                    .font(.system(size: 64))
                    .foregroundColor(BTColors.primaryGreen)
            }
            
            VStack(spacing: 12) {
                Text("Create Your Account")
                    .font(BTFonts.title())
                    .foregroundColor(BTColors.textPrimary)
                
                Text("Sign in to save your progress, sync across devices, and start planting trees.")
                    .font(BTFonts.body())
                    .foregroundColor(BTColors.textSecondary)
                    .multilineTextAlignment(.center)
                    .lineSpacing(4)
            }
            
            SignInWithAppleButton(.signIn) { request in
                request.requestedScopes = [.fullName, .email]
                request.nonce = authViewModel.generateNonce()
            } onCompletion: { result in
                authViewModel.handleSignIn(result: result)
            }
            .signInWithAppleButtonStyle(.black)
            .frame(height: 50)
            .cornerRadius(BTConstants.buttonCornerRadius)
            .padding(.horizontal, BTConstants.largePadding)
            
            if authViewModel.isLoading {
                ProgressView()
                    .tint(BTColors.primaryGreen)
            }
            
            if let error = authViewModel.errorMessage {
                Text(error)
                    .font(BTFonts.caption())
                    .foregroundColor(BTColors.error)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }
            
            Spacer()
            Spacer()
        }
        .padding(.horizontal, BTConstants.largePadding)
    }
}

#Preview {
    SignInPageView()
        .environmentObject(AuthViewModel())
        .background(BTColors.background)
}
