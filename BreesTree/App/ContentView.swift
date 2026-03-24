import SwiftUI

/// Root navigation controller — routes between onboarding and main tab view
struct ContentView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    
    var body: some View {
        Group {
            if !authViewModel.isAuthenticated {
                OnboardingContainerView()
            } else if let user = authViewModel.currentUser, !user.hasCompletedOnboarding {
                OnboardingContainerView()
            } else {
                MainTabView()
            }
        }
        .animation(.easeInOut(duration: BTConstants.defaultAnimationDuration), value: authViewModel.isAuthenticated)
        .onAppear {
            authViewModel.restoreSession()
        }
    }
}

/// Main tab bar navigation
struct MainTabView: View {
    @State private var selectedTab: Tab = .home
    
    enum Tab: String, CaseIterable {
        case home = "Home"
        case forest = "My Forest"
        case impact = "Impact"
        case rewards = "Rewards"
        case profile = "Profile"
        
        var iconName: String {
            switch self {
            case .home: return "house.fill"
            case .forest: return "leaf.fill"
            case .impact: return "chart.bar.fill"
            case .rewards: return "gift.fill"
            case .profile: return "person.fill"
            }
        }
    }
    
    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView()
                .tabItem {
                    Label(Tab.home.rawValue, systemImage: Tab.home.iconName)
                }
                .tag(Tab.home)
            
            ForestView()
                .tabItem {
                    Label(Tab.forest.rawValue, systemImage: Tab.forest.iconName)
                }
                .tag(Tab.forest)
            
            ImpactView()
                .tabItem {
                    Label(Tab.impact.rawValue, systemImage: Tab.impact.iconName)
                }
                .tag(Tab.impact)
            
            RewardsView()
                .tabItem {
                    Label(Tab.rewards.rawValue, systemImage: Tab.rewards.iconName)
                }
                .tag(Tab.rewards)
            
            ProfileView()
                .tabItem {
                    Label(Tab.profile.rawValue, systemImage: Tab.profile.iconName)
                }
                .tag(Tab.profile)
        }
        .tint(BTColors.primaryGreen)
    }
}

#Preview {
    ContentView()
        .environmentObject(AuthViewModel())
}
