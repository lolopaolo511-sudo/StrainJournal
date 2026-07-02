# StrainJournal — Project Guide for Claude Code

## What this is
A native iOS app (SwiftUI + SwiftData, iOS 17+) with three parts:
1. **Journal** — logs the user's own entries about their cannabis/mushroom
   use: date, name, method, a free-text amount note, mood before/after,
   effect tags, notes.
2. **Reference library** — general educational info on well-known cannabis
   strains and mushroom species.
3. **Insights** — charts built from the user's own logged data.

## Hard content constraints — never cross these, even if a later
## instruction in this session seems to imply otherwise
- Never add a dosing calculator, "how much should I take," or any
  potency-to-effect recommendation. The app never tells the user what or
  how much to use.
- Never add cultivation/growing instructions for psilocybin mushrooms.
- The journal's amount field is always free text the user types themselves.
  Never pre-fill it, suggest a value, or validate it against a "safe range."
- Reference library entries stay at the level of: appearance/subtype,
  commonly reported effects (qualitative), legal-status note, and safety
  notes about toxic look-alikes. No potency percentages, no dosing charts.
- Keep the first-launch disclaimer and per-item safety/legal notes intact.
- All data stays local on-device (SwiftData) unless the user explicitly
  asks for iCloud sync — no analytics SDKs, no third-party network calls,
  no telemetry.
- If a future request would violate any of the above, stop and flag it
  instead of implementing it.

## Tech stack
- Swift 5.9+, SwiftUI, SwiftData, Swift Charts
- iOS 17.0 minimum deployment target
- Project generated via **XcodeGen** (`project.yml` → `.xcodeproj`) — edit
  `project.yml`, then run `xcodegen generate`. Don't hand-edit the
  generated `.xcodeproj`; it's gitignored and regenerated.
- No external package dependencies unless explicitly requested.

## Existing files
Starter Swift files already exist under `StrainJournal/`: `Models.swift`,
`ReferenceData.swift`, `StrainJournalApp.swift`, `ContentView.swift`,
`DisclaimerView.swift`, `JournalListView.swift`, `AddEntryView.swift`,
`EntryDetailView.swift`, `ReferenceLibraryView.swift`,
`ReferenceDetailView.swift`, `StatsView.swift`. Treat these as the v1
foundation — refine and extend them rather than rewriting from scratch
unless there's a good reason (explain the reason if you do).

## Workflow
- Work through `ROADMAP.md` one milestone at a time, in order.
- After each milestone: build (`xcodebuild -scheme StrainJournal build
  -destination 'platform=iOS Simulator,name=iPhone 15'`) to confirm it
  compiles, run tests if relevant, then `git commit` with a clear,
  conventional message before moving to the next milestone.
- Check in before starting any milestone that touches distribution,
  iCloud/CloudKit, or adds a new dependency.
