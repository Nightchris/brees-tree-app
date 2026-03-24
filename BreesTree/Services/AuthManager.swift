import Foundation
import AuthenticationServices
import CryptoKit
import FirebaseAuth

/// Manages Apple Sign In + Firebase Authentication
final class AuthManager: ObservableObject {
    static let shared = AuthManager()
    
    @Published var isAuthenticated: Bool = false
    @Published var currentUserId: String?
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    private var currentNonce: String?
    
    private init() {}
    
    // MARK: - Apple Sign In
    
    func generateNonce() -> String {
        let nonce = randomNonceString()
        currentNonce = nonce
        return sha256(nonce)
    }
    
    func handleSignInWithApple(result: Result<ASAuthorization, Error>) async {
        await MainActor.run { isLoading = true }
        
        switch result {
        case .success(let authorization):
            guard let appleIDCredential = authorization.credential as? ASAuthorizationAppleIDCredential,
                  let rawNonce = currentNonce,
                  let identityToken = appleIDCredential.identityToken,
                  let idTokenString = String(data: identityToken, encoding: .utf8) else {
                await MainActor.run {
                    errorMessage = "Failed to process Apple Sign In credentials."
                    isLoading = false
                }
                return
            }
            
            do {
                let credential = OAuthProvider.appleCredential(
                    withIDToken: idTokenString,
                    rawNonce: rawNonce,
                    fullName: appleIDCredential.fullName
                )
                let authResult = try await Auth.auth().signIn(with: credential)
                let uid = authResult.user.uid
                
                await MainActor.run {
                    self.currentUserId = uid
                    self.isAuthenticated = true
                    self.isLoading = false
                    self.errorMessage = nil
                }
                
                print("[Auth] Signed in with Apple. UID: \(uid)")
                AnalyticsManager.shared.logEvent(.signIn)
                
            } catch {
                await MainActor.run {
                    errorMessage = error.localizedDescription
                    isLoading = false
                }
                print("[Auth] Firebase sign-in failed: \(error.localizedDescription)")
            }
            
        case .failure(let error):
            await MainActor.run {
                errorMessage = error.localizedDescription
                isLoading = false
            }
            print("[Auth] Apple Sign In failed: \(error.localizedDescription)")
        }
    }
    
    // MARK: - Sign Out
    
    func signOut() {
        do {
            try Auth.auth().signOut()
        } catch {
            print("[Auth] Sign out error: \(error.localizedDescription)")
        }
        currentUserId = nil
        isAuthenticated = false
        print("[Auth] User signed out")
    }
    
    // MARK: - Auth State Listener
    
    func listenForAuthChanges() {
        Auth.auth().addStateDidChangeListener { [weak self] _, user in
            DispatchQueue.main.async {
                self?.currentUserId = user?.uid
                self?.isAuthenticated = user != nil
            }
        }
    }
    
    // MARK: - Nonce Helpers
    
    private func randomNonceString(length: Int = 32) -> String {
        precondition(length > 0)
        var randomBytes = [UInt8](repeating: 0, count: length)
        let errorCode = SecRandomCopyBytes(kSecRandomDefault, randomBytes.count, &randomBytes)
        if errorCode != errSecSuccess {
            fatalError("Unable to generate nonce. SecRandomCopyBytes failed with OSStatus \(errorCode)")
        }
        let charset: [Character] = Array("0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvxyz-._")
        return String(randomBytes.map { charset[Int($0) % charset.count] })
    }
    
    private func sha256(_ input: String) -> String {
        let inputData = Data(input.utf8)
        let hashedData = SHA256.hash(data: inputData)
        return hashedData.compactMap { String(format: "%02x", $0) }.joined()
    }
}
