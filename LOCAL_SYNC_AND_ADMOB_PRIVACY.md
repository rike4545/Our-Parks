# Our Parks: local sync and AdMob release checklist

## Sync the iOS Duo / iOS 27 / AdMob branch locally

Local project folder:

`/Users/bryan/Desktop/App Development/Archived App Development/Our Parks`

Open Terminal and run:

```bash
cd "/Users/bryan/Desktop/App Development/Archived App Development/Our Parks"

# Inspect local changes first. Do not discard them.
git status --short --branch
git branch --show-current
git log -1 --oneline
git remote -v

# Fetch remote refs without changing your working files.
git fetch origin

# Inspect the PR branch and compare it with your current branch.
git log --oneline --decorate -5 origin/feature/iphone-duo-ios27-native-admob
git diff --stat HEAD..origin/feature/iphone-duo-ios27-native-admob
```

If `git status --short` shows local changes, stop and review them before switching branches. Commit the work to an appropriate branch or make a verified backup first; do not run `git reset --hard`, `git clean`, or overwrite local files to force the sync.

When the working tree is clean (or your changes have been safely preserved), create/switch to the PR branch:

```bash
git switch --track -c feature/iphone-duo-ios27-native-admob origin/feature/iphone-duo-ios27-native-admob
```

If that local branch already exists, use:

```bash
git switch feature/iphone-duo-ios27-native-admob
git pull --ff-only origin feature/iphone-duo-ios27-native-admob
```

Confirm the branch and files:

```bash
git status --short --branch
git log -1 --oneline
git diff --stat origin/main...HEAD
```

Open `Our Parks.xcodeproj` in Xcode, allow Swift Package Manager to resolve dependencies, and build/run on a simulator. Test both a compact iPhone layout and a wide/dual-screen layout. Use Debug builds and Google's sample ad units while testing; never click live production ads during development.

## AdMob privacy and permission checklist

- The existing `GADApplicationIdentifier` in `AppInfo.plist` is the AdMob **app ID**, not an ad-unit ID. Keep it unchanged.
- The native and banner formats require their own ad-unit IDs. Debug builds should use Google's sample IDs; production IDs should only be used in Release builds.
- The Google User Messaging Platform (UMP) package is already in the project's Swift Package Manager resolution. Before release, ensure the app requests consent information, presents any required consent form, and only requests ads when UMP reports that ads may be requested. Make ad views retry after consent becomes available.
- Do not add `NSUserTrackingUsageDescription` or request App Tracking Transparency authorization unless the app actually requests tracking permission/IDFA. Contextual ads alone do not require an ATT prompt. If tracking is implemented, the prompt must explain the real use, and ad requests must respect the user's choice.
- Review the Google Mobile Ads SDK privacy manifest and App Store privacy disclosures against the SDK version and the app's actual data collection/sharing. Never claim privacy compliance based solely on the presence of a manifest.
- Validate the native ad layout and required native-ad asset registration with the Google Mobile Ads SDK 13.2.0, test ad failure/no-fill behavior, and verify the real production unit after Google has had time to activate it.
- Test consent flows for first launch, previously saved consent, consent unavailable/error, and users who do not authorize tracking (if ATT is implemented). Do not block core park information if ads or consent loading fail.

## Current validation status

The GitHub PR currently contains the adaptive Home layout and native AdMob placement. An Xcode build and simulator/device validation have not yet been confirmed. Treat the branch as unvalidated until those checks pass.
