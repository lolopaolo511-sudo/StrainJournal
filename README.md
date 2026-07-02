# StrainJournal

A native SwiftUI iOS app: a private journal/tracker plus a general
educational reference library for cannabis strains and mushroom species.
iOS 17+, SwiftData, Swift Charts. All data stays on-device.

## Quick start (on your Mac)
```bash
brew install xcodegen
xcodegen generate
open StrainJournal.xcodeproj
```
Then in Xcode: set your Team under Signing & Capabilities, pick your
iPhone or a simulator, and run.

## Project structure
- `project.yml` — XcodeGen spec (source of truth for the Xcode project;
  the generated `.xcodeproj` is gitignored)
- `StrainJournal/` — app source
- `StrainJournalTests/` — unit tests
- `CLAUDE.md` — persistent project context and content guardrails for
  Claude Code
- `ROADMAP.md` — milestone plan

## Building with Claude Code
This repo is set up to be built out incrementally with Claude Code on your
machine. See `CLAUDE.md` for the constraints Claude Code should follow and
`ROADMAP.md` for the milestone plan. A ready-to-paste kickoff prompt is in
the chat message that generated this repo.

## Note on content
This isn't legal or medical advice. Cannabis and psilocybin laws vary a lot
by location — know what applies where you live. The app deliberately does
not include dosing guidance or cultivation instructions; see `CLAUDE.md`
for the full list of content constraints if you extend it.
