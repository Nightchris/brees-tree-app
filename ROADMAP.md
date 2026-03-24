# Bree's Tree — Development Roadmap

## Phase 1: MVP (Weeks 1–4)

**Goal:** Core loop working end-to-end with mock/test data.

### Week 1–2: Foundation
- [x] Project architecture and folder structure
- [x] Data models (BTUser, PlantedTree, StepRecord, Sponsor, Campaign, Challenge, Reward)
- [x] Theme system (colors, fonts, constants)
- [x] Reusable UI components (BTCard, BTButton, BTProgressRing)
- [x] HealthKit manager (authorization, step fetching, background delivery)
- [x] Auth manager (Apple Sign In skeleton)
- [x] Notification manager (daily reminders, milestone alerts)
- [x] Analytics manager (event tracking skeleton)
- [x] Step sync service (HealthKit to credit calculation to Firestore)

### Week 2–3: Screens
- [x] Onboarding flow (Welcome, Mission, Health Permission, Sign In)
- [x] Home dashboard (step count, progress ring, streak, impact summary)
- [x] My Forest (tree grid, tree detail view)
- [x] Impact page (lifetime stats, CO2 estimate, source breakdown)
- [x] Rewards page (campaigns, challenges, sponsors, reward catalog)
- [x] Profile/Settings (notifications, health status, privacy links, sign out)
- [x] Tab-based navigation

### Week 3–4: Backend Integration
- [ ] Set up Firebase project
- [ ] Integrate Firebase SDK via SPM
- [ ] Wire up Apple Sign In with Firebase Auth
- [ ] Wire up Firestore CRUD (replace mock implementations)
- [ ] Wire up Firebase Analytics events
- [ ] Test end-to-end flow: sign in > sync steps > earn credit > see tree
- [ ] Deploy Firestore security rules

### MVP Deliverable
- Functional app running on device/simulator
- Sign in, sync steps, earn tree credits, view forest
- All data persisted in Firestore
- Mock sponsors/campaigns for demo purposes

---

## Phase 2: Beta (Weeks 5–8)

**Goal:** Polish, real-world testing, sponsor framework ready.

### Features
- [ ] Background step sync (BGTaskScheduler)
- [ ] Real push notifications (Firebase Cloud Messaging)
- [ ] Pull-to-refresh on all data screens
- [ ] Onboarding animation polish
- [ ] Tree species variety with distinct visuals
- [ ] Streak celebration animations
- [ ] Challenge enrollment and progress tracking
- [ ] Campaign contribution tracking (user steps count toward community goal)
- [ ] Donation flow (Apple Pay / in-app purchase skeleton)
- [ ] Dark mode support
- [ ] Widget for home screen (step count + tree progress)

### Quality
- [ ] Unit tests for StepSyncService (credit calculation, streak logic)
- [ ] Unit tests for ViewModels
- [ ] UI snapshot tests for key screens
- [ ] Accessibility audit (VoiceOver, Dynamic Type, contrast)
- [ ] Performance profiling (HealthKit query efficiency)
- [ ] Error handling and offline resilience
- [ ] App icon and launch screen design

### Beta Deliverable
- TestFlight build distributed to 20-50 beta testers
- Feedback collection via TestFlight or in-app survey
- Analytics dashboard reviewed for engagement patterns

---

## Phase 3: Launch (Weeks 9–12)

**Goal:** App Store submission, first sponsor onboarded, public launch.

### Features
- [ ] Sponsor admin portal (web dashboard or Firebase console workflow)
- [ ] Real tree-planting partner integration (API or manual process)
- [ ] Sponsor campaign management (create, monitor, close)
- [ ] User donation receipts
- [ ] Premium tier placeholder (future: ad-free, extra badges, custom goals)
- [ ] Social sharing (share impact card to Instagram/Twitter)
- [ ] Leaderboard (opt-in, privacy-respecting)
- [ ] Localization (English first, prep for Spanish)

### App Store Prep
- [ ] Privacy Policy hosted at real URL
- [ ] Terms of Service hosted at real URL
- [ ] App Store screenshots (6.7", 6.5", 5.5")
- [ ] App Store description and keywords
- [ ] App Review notes (explain HealthKit usage, demo account)
- [ ] HealthKit usage description in Info.plist
- [ ] Age rating assessment
- [ ] Export compliance declaration

### Launch Deliverable
- App live on App Store
- At least 1 sponsor campaign active
- Marketing site or landing page
- Press kit prepared

---

## Future Considerations (Post-Launch)

- Android version (Kotlin/Jetpack Compose or cross-platform)
- Apple Watch companion app
- Group/team challenges (families, workplaces, schools)
- Tree partner dashboard with planting verification
- Carbon credit marketplace integration
- Gamification expansion (seasonal events, rare tree species)
- AR forest viewer
- School/education program
