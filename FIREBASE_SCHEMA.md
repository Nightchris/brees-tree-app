# Bree's Tree — Firebase Schema

## Firestore Database Structure

### Collection: `users/{uid}`

| Field | Type | Description |
|---|---|---|
| `id` | string | Firebase UID (matches doc ID) |
| `displayName` | string | User's display name |
| `email` | string? | Email (from Apple Sign In, may be hidden) |
| `avatarURL` | string? | Profile image URL |
| `joinedDate` | timestamp | Account creation date |
| `lifetimeSteps` | number | Total steps across all time |
| `totalTreesPlanted` | number | Total trees planted |
| `currentStreak` | number | Current consecutive goal-met days |
| `longestStreak` | number | All-time best streak |
| `dailyStepGoal` | number | User's chosen daily goal (default 8000) |
| `notificationsEnabled` | boolean | Notification preference |
| `healthKitConnected` | boolean | Whether HealthKit is authorized |
| `hasCompletedOnboarding` | boolean | Onboarding flow completed |

### Subcollection: `users/{uid}/steps/{yyyy-MM-dd}`

| Field | Type | Description |
|---|---|---|
| `id` | string | Date string "yyyy-MM-dd" |
| `date` | timestamp | Calendar date |
| `stepCount` | number | Total steps for the day |
| `goalMet` | boolean | Whether daily goal was met |
| `treeCreditsEarned` | number | Fractional credits (steps / 10000) |
| `syncedAt` | timestamp | Last HealthKit sync time |

### Subcollection: `users/{uid}/trees/{treeId}`

| Field | Type | Description |
|---|---|---|
| `id` | string | Auto-generated tree ID |
| `species` | string | Tree species name |
| `datePlanted` | timestamp | Date the tree was funded |
| `source` | string | "stepsEarned", "sponsorFunded", or "userDonation" |
| `sponsorId` | string? | Sponsor who funded (if applicable) |
| `sponsorName` | string? | Sponsor display name |
| `campaignId` | string? | Campaign that triggered the planting |
| `co2OffsetKg` | number | Estimated annual CO2 offset in kg |
| `imageAssetName` | string? | Asset name or remote image URL |

### Collection: `sponsors/{sponsorId}`

| Field | Type | Description |
|---|---|---|
| `id` | string | Sponsor ID |
| `name` | string | Sponsor/business name |
| `description` | string | Short description |
| `logoAssetName` | string? | Logo image reference |
| `websiteURL` | string? | External website |
| `isLocal` | boolean | Local vs national sponsor |
| `isActive` | boolean | Currently active |
| `totalTreesFunded` | number | Lifetime trees funded |
| `joinedDate` | timestamp | When sponsor joined |

### Collection: `campaigns/{campaignId}`

| Field | Type | Description |
|---|---|---|
| `id` | string | Campaign ID |
| `sponsorId` | string | Sponsor who runs this campaign |
| `sponsorName` | string | Sponsor display name |
| `title` | string | Campaign title |
| `description` | string | Campaign description |
| `imageAssetName` | string? | Campaign banner image |
| `startDate` | timestamp | Campaign start |
| `endDate` | timestamp | Campaign end |
| `stepGoal` | number | Community step goal to unlock |
| `currentSteps` | number | Community progress so far |
| `treesPromised` | number | Trees funded when goal is met |
| `treesPlanted` | number | Trees actually planted |
| `isActive` | boolean | Campaign is running |

### Collection: `challenges/{challengeId}`

| Field | Type | Description |
|---|---|---|
| `id` | string | Challenge ID |
| `title` | string | Challenge name |
| `description` | string | Challenge description |
| `type` | string | "daily", "weekly", "streak", "cumulative" |
| `stepGoal` | number | Steps required |
| `durationDays` | number | Duration in days |
| `rewardId` | string? | Linked reward ID |
| `treesOnCompletion` | number | Trees earned on completion |
| `sponsorId` | string? | Sponsoring entity |
| `isActive` | boolean | Currently available |
| `startDate` | timestamp | Challenge availability start |
| `endDate` | timestamp | Challenge availability end |

### Collection: `rewards/{rewardId}`

| Field | Type | Description |
|---|---|---|
| `id` | string | Reward ID |
| `title` | string | Reward name |
| `description` | string | Reward description |
| `iconAssetName` | string? | Icon/badge image |
| `type` | string | "badge", "discount", "treeBonus", "donation" |
| `requiredTrees` | number? | Trees needed to unlock |
| `requiredStreak` | number? | Streak days needed |
| `sponsorId` | string? | Sponsor providing the reward |
| `isActive` | boolean | Currently available |

---

## Firestore Security Rules (Starter)

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    
    match /users/{uid} {
      allow read, write: if request.auth != null && request.auth.uid == uid;
      
      match /steps/{stepId} {
        allow read, write: if request.auth != null && request.auth.uid == uid;
      }
      
      match /trees/{treeId} {
        allow read, write: if request.auth != null && request.auth.uid == uid;
      }
    }
    
    match /sponsors/{sponsorId} {
      allow read: if request.auth != null;
      allow write: if false; // Admin SDK only
    }
    
    match /campaigns/{campaignId} {
      allow read: if request.auth != null;
      allow write: if false; // Admin SDK only
    }
    
    match /challenges/{challengeId} {
      allow read: if request.auth != null;
      allow write: if false; // Admin SDK only
    }
    
    match /rewards/{rewardId} {
      allow read: if request.auth != null;
      allow write: if false; // Admin SDK only
    }
  }
}
```

## Firebase Setup Checklist

- [ ] Create Firebase project at console.firebase.google.com
- [ ] Enable Authentication > Sign-in method > Apple
- [ ] Create Firestore database (production mode)
- [ ] Deploy security rules above
- [ ] Download `GoogleService-Info.plist` and add to Xcode project
- [ ] Add Firebase SDK via Swift Package Manager
- [ ] Enable Firebase Analytics
- [ ] (Optional) Set up Firebase Cloud Messaging for remote push
