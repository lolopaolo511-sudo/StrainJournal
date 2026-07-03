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

## Installing on your own iPhone (personal device, free Apple ID)
This project currently targets **personal-device install only** — no
paid Apple Developer account is set up, so there's no TestFlight or App
Store distribution yet (see `ROADMAP.md` M7).

1. In Xcode, sign in with your Apple ID under **Xcode > Settings >
   Accounts** if you haven't already (a free Personal Team works).
2. Connect your iPhone via USB or Wi-Fi, select it as the run
   destination in Xcode's device picker, and hit Run.
3. On first install, the app won't open until you trust the developer
   certificate: on the iPhone, go to **Settings > General > VPN &
   Device Management**, tap your Apple ID under "Developer App", and
   tap **Trust**.
4. **Free-account builds expire after 7 days** — after that the app
   stops launching until you rebuild and reinstall from Xcode with your
   Mac connected. There's no way around this without a paid Apple
   Developer Program membership ($99/year), which would also unlock
   TestFlight and (retroactively) real CloudKit sync — see the M6 note
   in `ROADMAP.md`.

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
