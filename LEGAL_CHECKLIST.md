# Bree's Tree — Legal & Privacy Review Checklist

Everything below **must be reviewed by legal counsel** before App Store submission.

---

## 1. HealthKit Compliance

- [ ] **HealthKit Entitlement** — App must include the HealthKit entitlement in Xcode capabilities
- [ ] **Info.plist Usage Descriptions** — Must include:
  - `NSHealthShareUsageDescription` — "Bree's Tree reads your step count to track walking progress and earn tree-planting credits."
  - `NSHealthUpdateUsageDescription` — Not needed (read-only), but include if writing
- [ ] **HealthKit Data Policy** — Apple requires a clear explanation of:
  - What health data is accessed (step count only)
  - How it is used (tree credit calculation)
  - Whether it is stored remotely (yes, aggregated in Firestore)
  - Whether it is shared with third parties (no)
- [ ] **No HealthKit data in analytics** — Raw step counts must NOT be sent to analytics services
- [ ] **No HealthKit data in advertising** — Cannot use health data for ads or marketing
- [ ] **App Review compliance** — Apple may reject if HealthKit data use is not clearly justified

## 2. Apple Sign In Compliance

- [ ] **Sign in with Apple Guidelines** — Must follow Apple HIG for the button
- [ ] **Account Deletion** — Apple requires apps to offer account deletion if they offer account creation
  - Must delete user data from Firestore when account is deleted
  - Must revoke Apple Sign In token
- [ ] **Email Relay** — Handle Apple private relay email addresses correctly

## 3. Privacy Policy (Required)

- [ ] **Hosted at a public URL** — Must be accessible before App Store submission
- [ ] **Must disclose:**
  - Data collected (step count, email, display name)
  - How data is stored (Firebase/Google Cloud)
  - Data retention period
  - User rights (access, deletion, portability)
  - Third-party services used (Firebase, potentially tree partners)
  - Cookies/tracking (Firebase Analytics)
  - Contact information for privacy inquiries
- [ ] **App Store Privacy Labels** — Must accurately declare:
  - Data linked to identity
  - Data used for tracking
  - Data used for analytics

## 4. Terms of Service (Required)

- [ ] **Hosted at a public URL**
- [ ] **Must cover:**
  - Service description
  - User responsibilities
  - Limitation of liability
  - Dispute resolution
  - Termination conditions
  - Intellectual property

## 5. Environmental Claims

- [ ] **CO2 estimates are approximate** — Must be clearly labeled as estimates
  - Currently: "22 kg/year per tree" — varies by species, age, and location
  - Recommendation: Add a visible disclaimer on the Impact page
- [ ] **"Tree planting" claims** — If claiming trees are actually planted:
  - Must have a verifiable partnership with a tree-planting organization
  - Must be able to provide proof of planting upon request
  - FTC Green Guides apply (no greenwashing)
- [ ] **Sponsor claims** — Sponsor-funded trees must be backed by actual commitments
- [ ] **No misleading environmental impact statements**

## 6. Monetization & Financial

- [ ] **Donations** — If accepting donations:
  - May require nonprofit status or partnership with a 501(c)(3)
  - State-level charitable solicitation registration may be required
  - Must clearly state where money goes
  - Tax receipt requirements
- [ ] **In-App Purchases** — If adding premium features:
  - Must comply with App Store Review Guidelines section 3
  - Subscriptions must follow auto-renewable subscription rules
- [ ] **No debit card feature** — Confirmed, not applicable
- [ ] **Sponsor payments** — B2B agreements need separate contracts

## 7. Data Protection Regulations

### GDPR (if available in EU)
- [ ] Lawful basis for processing (consent for health data)
- [ ] Right to access
- [ ] Right to erasure
- [ ] Right to data portability
- [ ] Data Processing Agreement with Firebase/Google

### CCPA (if available in California)
- [ ] Right to know what data is collected
- [ ] Right to delete
- [ ] Right to opt-out of sale (we do not sell data, but must state this)
- [ ] "Do Not Sell My Personal Information" link if applicable

### COPPA (if targeting users under 13)
- [ ] Parental consent requirements
- [ ] Limited data collection
- [ ] Recommendation: Set minimum age to 13 to avoid COPPA

## 8. Push Notifications

- [ ] **User consent** — Must request permission before sending
- [ ] **Opt-out mechanism** — Must be easy to disable (Settings toggle)
- [ ] **Content restrictions** — No deceptive or spam notifications

## 9. Accessibility

- [ ] **ADA / Section 508** — App should be accessible
- [ ] **VoiceOver support** — All interactive elements must have accessibility labels
- [ ] **Dynamic Type** — Text should scale with system settings
- [ ] **Color contrast** — Minimum 4.5:1 ratio for text

## 10. Intellectual Property

- [ ] **App name "Bree's Tree"** — Trademark search recommended
- [ ] **No copyrighted assets** — All icons, images, illustrations must be original or properly licensed
- [ ] **No copied code/UI** from existing apps (e.g., Treecard)
- [ ] **Open source license compliance** — Check all dependencies

## 11. App Store Submission

- [ ] **App Review Guidelines** — Full review against Apple latest guidelines
- [ ] **Content rating** — Likely 4+ (no objectionable content)
- [ ] **Export compliance** — Declare encryption use (Firebase SDK uses HTTPS)
- [ ] **Demo account for reviewers** — Provide if sign-in is required
- [ ] **HealthKit justification** — Prepare written explanation for App Review team

---

## Summary: Must-Do Before Submission

| Item | Status |
|---|---|
| Privacy Policy URL | Not created |
| Terms of Service URL | Not created |
| Account deletion feature | Not implemented |
| HealthKit Info.plist descriptions | Not added |
| CO2 disclaimer on Impact page | Added in code |
| Tree-planting partner agreement | Not established |
| Trademark search for "Bree's Tree" | Not done |
| Legal counsel review | Not done |
| GDPR/CCPA compliance review | Not done |
| App Store Privacy Labels | Not configured |
