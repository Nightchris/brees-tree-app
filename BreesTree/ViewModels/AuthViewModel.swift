import Foundation
import AuthenticationServices
import Combine

/// Manages authentication state for the app
@MainActor
final class AuthViewModel: ObservableObject {
    @Published var isAuthenticated: Bool = false
    @Published var isLoading: Bool = false
    @Published var currentUser: BTUser?
    @Published var errorMessage: String?
    
    private let authManager = AuthManager.shared
    private let firestore = FirestoreManager.shared
    private let analytics = AnalyticsManager.shared
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        authManager.$isAuthenticated
            .receive(on: DispatchQueue.main)
            .assign(to: &$isAuthenticated)
        
        authManager.$isLoading
            .receive(on: DispatchQueue.main)
            .assign(to: &$isLoading)
        
        authManager.$errorMessage
            .receive(on: DispatchQueue.main)
            .assign(to: &$errorMessage)
    }
    
    // MARK: - Apple Sign In
    
    func generateNonce() -> String {
        authManager.generateNonce()
    }
    
    func handleSignIn(result: Result<ASAuthorization, Error>) {
        Task {
            await authManager.handleSignInWithApple(result: result)
            
            if let uid = authManager.currentUserId {
                if let existingUser = try? await firestore.fetchUser(uid: uid) {
                    self.currentUser = existingUser
                } else {
                    let newUser = BTUser(
                        id: uid,
                        displayName: "New User",
                        email: nil,
                        avatarURL: nil,
                        joinedDate: Date(),
                        lifetimeSteps: 0,
                        totalTreesPlanted: 0,
                        currentStreak: 0,
                        longestStreak: 0,
                        dailyStepGoal: BTConstants.defaultDailyStepGoal,
                        notificationsEnabled: true,
                        healthKitConnected: false,
                        hasCompletedOnboarding: false
                    )
                    try? await firestore.saveUser(newUser)
                    self.currentUser = newUser
                }
                
                analytics.setUserId(uid)
            }
        }
    }
    
    func signOut() {
        authManager.signOut()
        currentUser = nil
        analytics.setUserId(nil)
    }
    
    func restoreSession() {
        authManager.listenForAuthChanges()
    }
    
    // MARK: - Onboarding Complete
    
    func completeOnboarding() async {
        guard var user = currentUser else { return }
        user.hasCompletedOnboarding = true
        currentUser = user
        
        if let uid = authManager.currentUserId {
            try? await firestore.updateUser(uid: uid, fields: ["hasCompletedOnboarding": true])
        }
        analytics.logEvent(.onboardingCompleted)
    }
}
