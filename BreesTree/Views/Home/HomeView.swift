import SwiftUI

/// Main home dashboard — today's steps, progress ring, streak, impact summary
struct HomeView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    @StateObject private var viewModel = HomeViewModel()
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    StepProgressCard(
                        steps: viewModel.todaySteps,
                        goal: viewModel.dailyGoal,
                        progress: viewModel.stepGoalProgress
                    )
                    
                    BTCard {
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text("Next Tree Credit")
                                    .font(BTFonts.captionBold())
                                    .foregroundColor(BTColors.textSecondary)
                                
                                Text("\(Int(viewModel.treeProgressFraction * 100))%")
                                    .font(BTFonts.statSmall())
                                    .foregroundColor(BTColors.darkGreen)
                                
                                Text("\(viewModel.todaySteps.formatted()) / \(BTConstants.stepsPerTreeCredit.formatted()) steps")
                                    .font(BTFonts.caption())
                                    .foregroundColor(BTColors.textSecondary)
                            }
                            
                            Spacer()
                            
                            BTProgressRing(
                                progress: viewModel.treeProgressFraction,
                                lineWidth: 8,
                                size: 60,
                                progressColor: BTColors.darkGreen
                            )
                            .overlay(
                                Image(systemName: "tree.fill")
                                    .font(.system(size: 18))
                                    .foregroundColor(BTColors.darkGreen)
                            )
                        }
                    }
                    
                    HStack(spacing: 16) {
                        StreakCard(streak: viewModel.currentStreak)
                        ImpactSummaryCard(treesPlanted: viewModel.totalTreesPlanted)
                    }
                    
                    if viewModel.isSyncing {
                        HStack(spacing: 8) {
                            ProgressView()
                                .scaleEffect(0.8)
                            Text("Syncing steps...")
                                .font(BTFonts.caption())
                                .foregroundColor(BTColors.textSecondary)
                        }
                    }
                }
                .padding(.horizontal, BTConstants.defaultPadding)
                .padding(.top, 8)
            }
            .background(BTColors.background)
            .navigationTitle("Home")
            .refreshable {
                if let uid = authViewModel.currentUser?.id {
                    await viewModel.loadDashboard(uid: uid)
                }
            }
        }
        .task {
            if let uid = authViewModel.currentUser?.id {
                await viewModel.loadDashboard(uid: uid)
            }
        }
    }
}

#Preview {
    HomeView()
        .environmentObject(AuthViewModel())
}
