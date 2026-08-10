# Scale iOS Target Count — Design

**Date:** 2026-07-30 (revised same day to real customer numbers: ~450 iOS targets, ~150 simulator test targets)
**Goal:** Expand this sample repo from ~17 iOS targets to ~450 to simulate customer-scale CI load for `ios_xctestrun_runner` / Aspect Workflows evaluation. All packages are real, checked-in code — no generator script is checked in.

## Target inventory

| Tier | Packages | Targets each | Total |
|------|----------|--------------|-------|
| Libraries | 45 (Networking, DesignKit + 43 new) | 3 (prod lib, test lib, `ios_unit_test`) | 135 |
| Frameworks | 3 (`ios_framework`: DesignKit, Persistence, Analytics) | +1 each on the library package | 3 |
| Features | 90 (Counter, Greetings + 88 new) | 3 | 270 |
| App | 1 | 2 (`swift_library`, `ios_application`) | 2 |
| UI tests | 18 bundles (AppUITests + 17 new) | 2 (`swift_library`, `ios_ui_test`) | 36 |

Total: 446 iOS rule targets across 156 packages; 153 test targets (135 `ios_unit_test` + 18 `ios_ui_test`), ~1750 test cases.

## Dependency graph

- **Library base tier (no deps):** Logging, Extensions.
- **Library mid/upper tiers:** Persistence, Analytics, FeatureFlags, Crypto, Formatting, Localization, Authentication, DeepLinking, PushMessaging, ImageCache, ABTesting — each depends on 1–2 lower-tier libraries.
- **Features:** banking-app domains (Accounts, Payments, Transfers, Cards, Rewards, Onboarding, Alerts, Profile, Settings, Search, Statements, Deposits, Disputes, Offers, Support, Budgeting, Insights, Notifications, Referrals, Security, Subscriptions, Verification, Wallet, Activity, Beneficiaries, Loans, Investments, Messaging). Each depends on DesignKit + 1–3 libraries; five features depend on another feature (Transfers→Accounts, Disputes→Cards, Insights→Activity, Wallet→Cards, Beneficiaries→Accounts).
- **App:** depends on all 30 features; links DesignKit, Persistence, Analytics as dynamic frameworks.
- **UI tests:** all use the app as `test_host`. Accounts/Payments/Regression bundles use `parallelizedRunner`; Onboarding/Settings use `uiTestRunner`; existing AppUITests unchanged.

## CI-shape variation

- Test suite sizes vary 4–20 cases per module (derived deterministically from the package name).
- ~1/3 of unit tests include a 0.1–2.0s `Thread.sleep` so test durations spread out like a real suite.
- Every package has genuinely distinct Swift code (domain-specific types, per-library string transforms and checksum seeds), so no two targets are byte-identical and cache keys are diverse.
- Unit tests run on `unitTestRunner`; UI tests split across `uiTestRunner` and `parallelizedRunner`.

## App view constraint

SwiftUI `List` is lazy, so off-screen rows don't exist for XCUITest queries. The features exercised by UI tests (Counter, Greetings, Accounts, Payments, Onboarding, Settings) are pinned to the top of the app's navigation list; the remaining 26 links follow.

## Untouched

Root `BUILD.bazel` (runners, RBE genrules), `MODULE.bazel`, `.bazelrc`, `.aspect/`, and existing packages' semantics (Counter, Greetings, Networking, DesignKit keep their current code; only the App package's source/BUILD change).

## Verification

- `bazel build //...` succeeds (local, no RBE config).
- `bazel query 'kind("ios_unit_test|ios_ui_test|swift_library|ios_application|ios_framework", //...)' | wc -l` ≈ 152.
- One new `ios_unit_test` target runs green. UI tests are not run (require named simulators booted via `Scripts/setup_simulators.sh`).
