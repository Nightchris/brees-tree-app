import SwiftUI

/// Profile & Settings screen — notifications, privacy, health status, account
struct ProfileView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    @StateObject private var viewModel = ProfileViewModel()
    @State private var showSignOutAlert = false
    
    var body: some View {
        NavigationStack {
            List {
                Section {
                    HStack(spacing: 16) {
                        ZStack {
                            Circle()
                                .fill(BTColors.lightGreen.opacity(0.3))
                                .frame(width: 60, height: 60)
                            Text(String(viewModel.user.displayName.prefix(1)).uppercased())
                                .font(BTFonts.title2())
                                .foregroundColor(BTColors.darkGreen)
                        }
                        VStack(alignment: .leading, spacing: 4) {
                            Text(viewModel.user.displayName)
                                .font(BTFonts.title3())
                                .foregroundColor(BTColors.textPrimary)
                            Text("Member since \(viewModel.user.joinedDate.formattedMedium)")
                                .font(BTFonts.caption())
                                .foregroundColor(BTColors.textSecondary)
                        }
                    }
                    .padding(.vertical, 8)
                }
                
                Section("Health") {
                    HStack {
                        Label("Apple Health", systemImage: "heart.text.square.fill")
                            .foregroundColor(BTColors.textPrimary)
                        Spacer()
                        Text(viewModel.healthKitConnected ? "Connected" : "Not Connected")
                            .font(BTFonts.caption())
                            .foregroundColor(viewModel.healthKitConnected ? BTColors.success : BTColors.textSecondary)
                    }
                    HStack {
                        Label("Daily Step Goal", systemImage: "figure.walk")
                            .foregroundColor(BTColors.textPrimary)
                        Spacer()
                        Text("\(viewModel.user.dailyStepGoal.formatted()) steps")
                            .font(BTFonts.caption())
                            .foregroundColor(BTColors.textSecondary)
                    }
                }
                
                Section("Notifications") {
                    Toggle(isOn: $viewModel.notificationsEnabled) {
                        Label("Daily Reminders", systemImage: "bell.fill")
                            .foregroundColor(BTColors.textPrimary)
                    }
                    .tint(BTColors.primaryGreen)
                    .onChange(of: viewModel.notificationsEnabled) { _, newValue in
                        Task { await viewModel.toggleNotifications(newValue) }
                    }
                }
                
                Section("Privacy & Legal") {
                    Link(destination: viewModel.privacyPolicyURL) {
                        HStack {
                            Label("Privacy Policy", systemImage: "lock.shield.fill")
                                .foregroundColor(BTColors.textPrimary)
                            Spacer()
                            Image(systemName: "arrow.up.right")
                                .font(.caption)
                                .foregroundColor(BTColors.textSecondary)
                        }
                    }
                    Link(destination: viewModel.termsOfServiceURL) {
                        HStack {
                            Label("Terms of Service", systemImage: "doc.text.fill")
                                .foregroundColor(BTColors.textPrimary)
                            Spacer()
                            Image(systemName: "arrow.up.right")
                                .font(.caption)
                                .foregroundColor(BTColors.textSecondary)
                        }
                    }
                }
                
                Section("Account") {
                    Button(role: .destructive) {
                        showSignOutAlert = true
                    } label: {
                        Label("Sign Out", systemImage: "rectangle.portrait.and.arrow.right")
                    }
                }
                
                Section {
                    HStack {
                        Text("Version")
                            .foregroundColor(BTColors.textSecondary)
                        Spacer()
                        Text("1.0.0 (MVP)")
                            .font(BTFonts.caption())
                            .foregroundColor(BTColors.textSecondary)
                    }
                }
            }
            .listStyle(.insetGrouped)
            .scrollContentBackground(.hidden)
            .background(BTColors.background)
            .navigationTitle("Profile")
            .alert("Sign Out", isPresented: $showSignOutAlert) {
                Button("Cancel", role: .cancel) {}
                Button("Sign Out", role: .destructive) {
                    authViewModel.signOut()
                }
            } message: {
                Text("Are you sure you want to sign out?")
            }
        }
        .task {
            if let uid = authViewModel.currentUser?.id {
                await viewModel.loadProfile(uid: uid)
            }
        }
    }
}

#Preview {
    ProfileView()
        .environmentObject(AuthViewModel())
}
