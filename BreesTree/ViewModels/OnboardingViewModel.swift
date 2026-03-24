import Foundation

/// Manages the onboarding flow state
@MainActor
final class OnboardingViewModel: ObservableObject {
    @Published var currentPage: Int = 0
    @Published var healthKitGranted: Bool = false
    @Published var isRequestingHealth: Bool = false
    
    private let healthKit = HealthKitManager.shared
    private let analytics = AnalyticsManager.shared
    
    let totalPages = BTConstants.onboardingPageCount
    
    var isLastPage: Bool {
        currentPage >= totalPages - 1
    }
    
    var canProceed: Bool {
        switch currentPage {
        case 2: return healthKitGranted
        default: return true
        }
    }
    
    func nextPage() {
        guard currentPage < totalPages - 1 else { return }
        currentPage += 1
    }
    
    func previousPage() {
        guard currentPage > 0 else { return }
        currentPage -= 1
    }
    
    func requestHealthPermission() async {
        isRequestingHealth = true
        analytics.logEvent(.healthPermissionRequested)
        
        do {
            try await healthKit.requestAuthorization()
            healthKitGranted = true
            analytics.logEvent(.healthPermissionGranted)
        } catch {
            healthKitGranted = false
            analytics.logEvent(.healthPermissionDenied)
            print("[Onboarding] HealthKit permission error: \(error.localizedDescription)")
        }
        
        isRequestingHealth = false
    }
    
    func onAppear() {
        analytics.logEvent(.onboardingStarted)
    }
}
