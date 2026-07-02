# Roadmap & Milestones

Work through these in order. Build and commit after each one. Don't skip
ahead without checking in first.

## M0 — Project bootstrap
- [ ] `brew install xcodegen` (and Homebrew itself, if not already installed)
- [ ] Confirm `project.yml` matches the target layout described in CLAUDE.md
- [ ] `xcodegen generate`, open `StrainJournal.xcodeproj`, confirm it builds
      and runs on a simulator with the existing starter files
- [ ] `git init`, first commit: "M0: project bootstrap"

## M1 — Data layer hardening
- [ ] Review `Models.swift`
- [ ] Flesh out `StrainJournalTests/JournalEntryTests.swift` (a starter file
      already exists) — cover category/method round-tripping, defaults,
      effect-tag mutation
- [ ] Run tests via `xcodebuild test`
- [ ] Commit: "M1: data layer + tests"

## M2 — Journal CRUD polish
- [ ] Verify add/edit/delete end-to-end on the simulator
- [ ] Add a delete confirmation dialog (avoid accidental data loss)
- [ ] Add empty-state and validation polish (e.g. sensible default date)
- [ ] Commit: "M2: journal CRUD polish"

## M3 — Reference library content pass
- [ ] Optionally expand `ReferenceData.swift` with more entries — same
      format, same content constraints (see CLAUDE.md)
- [ ] Persist the last-used category filter via `@AppStorage`
- [ ] Polish `ReferenceDetailView` layout (spacing, dark mode check)
- [ ] Commit: "M3: reference library polish"

## M4 — Insights
- [ ] Add a date-range control to `StatsView` (7 / 30 / 90 days / all time)
- [ ] Add a "most-logged strain/species" stat
- [ ] Commit: "M4: insights"

## M5 — Onboarding & accessibility (check in before starting)
- [ ] Confirm the disclaimer sheet shows once and persists correctly
- [ ] VoiceOver labels on icon-only buttons (e.g. the "+" toolbar button)
- [ ] Dynamic Type check — long strings shouldn't clip or truncate badly
- [ ] App icon + accent color
- [ ] Commit: "M5: polish & accessibility"

## M6 — Optional: iCloud sync (check in before starting)
- [ ] Add a CloudKit container, switch `ModelConfiguration` to sync
- [ ] Test across two simulators or a simulator + device
- [ ] Commit: "M6: iCloud sync"

## M7 — Distribution prep (check in before starting)
- [ ] Decide target: personal device only (free Apple ID, 7-day refresh)
      vs. a paid Apple Developer account + TestFlight
- [ ] Note: content involving cannabis/psilocybin is likely to face App
      Store review friction for a public release — read Apple's App Store
      Review Guidelines on controlled substances before assuming public
      distribution is viable. Personal-use install or TestFlight is the
      realistic first target.
- [ ] Commit: "M7: distribution prep"
