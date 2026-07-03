# Roadmap & Milestones

Work through these in order. Build and commit after each one. Don't skip
ahead without checking in first.

## M0 — Project bootstrap
- [x] `brew install xcodegen` (and Homebrew itself, if not already installed)
- [x] Confirm `project.yml` matches the target layout described in CLAUDE.md
- [x] `xcodegen generate`, open `StrainJournal.xcodeproj`, confirm it builds
      and runs on a simulator with the existing starter files
- [x] `git init`, first commit: "M0: project bootstrap"

## M1 — Data layer hardening
- [x] Review `Models.swift`
- [x] Flesh out `StrainJournalTests/JournalEntryTests.swift` (a starter file
      already exists) — cover category/method round-tripping, defaults,
      effect-tag mutation
- [x] Run tests via `xcodebuild test`
- [x] Commit: "M1: data layer + tests"

## M2 — Journal CRUD polish
- [x] Verify add/edit/delete end-to-end on the simulator
- [x] Add a delete confirmation dialog (avoid accidental data loss)
- [x] Add empty-state and validation polish (e.g. sensible default date)
- [x] Commit: "M2: journal CRUD polish"

## M3 — Reference library content pass
- [x] Optionally expand `ReferenceData.swift` with more entries — same
      format, same content constraints (see CLAUDE.md)
- [x] Persist the last-used category filter via `@AppStorage`
- [x] Polish `ReferenceDetailView` layout (spacing, dark mode check)
- [x] Commit: "M3: reference library polish"

## M4 — Insights
- [x] Add a date-range control to `StatsView` (7 / 30 / 90 days / all time)
- [x] Add a "most-logged strain/species" stat
- [x] Commit: "M4: insights"

## M5 — Onboarding & accessibility (check in before starting)
- [x] Confirm the disclaimer sheet shows once and persists correctly
- [x] VoiceOver labels on icon-only buttons (e.g. the "+" toolbar button)
- [x] Dynamic Type check — long strings shouldn't clip or truncate badly
- [x] App icon + accent color
- [x] Commit: "M5: polish & accessibility"

## M6 — Optional: iCloud sync (check in before starting)
- [x] Add a CloudKit container, switch `ModelConfiguration` to sync
- [x] Test across two simulators or a simulator + device
- [x] Commit: "M6: iCloud sync"

**Outcome: reverted, not shipped.** CloudKit entitlements + a synced
`ModelConfiguration` were wired up and built fine, but real sync failed
with `CKError "Bad Container"` — the container was never registered
with Apple's servers. Driving Xcode's Signing & Capabilities UI surfaced
the real blocker directly: *"Personal development teams... do not
support the iCloud capability."* This is a hard Apple platform
restriction on free/Personal Teams, not a config problem — it requires
the paid Apple Developer Program ($99/year). Since that account doesn't
exist yet, all M6 changes were reverted and the app is back to
local-only SwiftData storage (the CLAUDE.md default). Revisit if/when a
paid account is set up.

## M7 — Distribution prep (check in before starting)
- [x] Decide target: personal device only (free Apple ID, 7-day refresh)
      vs. a paid Apple Developer account + TestFlight
- [x] Note: content involving cannabis/psilocybin is likely to face App
      Store review friction for a public release — read Apple's App Store
      Review Guidelines on controlled substances before assuming public
      distribution is viable. Personal-use install or TestFlight is the
      realistic first target.
- [x] Commit: "M7: distribution prep"

**Decision: personal device only**, for the same reason M6 was
deferred — only a free Personal Team is set up. See README.md for the
on-device install steps and the 7-day re-signing caveat. TestFlight/App
Store distribution stays out of scope until a paid Developer Program
membership exists; at that point, also re-read Apple's current App
Store Review Guidelines on controlled-substance content before
assuming public distribution is viable — this app's lack of dosing
guidance and lack of a marketplace/commerce angle likely help, but
that's not a guarantee.
