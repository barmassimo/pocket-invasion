# Changelog

## Unreleased

## 1.4.0 - 2027-01-02

### Added

- Choose Easy, Medium (default) or Hard before each run. Wave pace is 85%,
  100% or 115%, with 0, 1000 or 2500 starting points respectively. Blinking
  corners and sound cues mark selection and start. After 30 seconds idle,
  the difficulty screen returns to the briefing.
- Armed egg carriers marked `FIRE x2` appear on wave seven and every ten
  waves thereafter. They have at least 30 HP and drop a glowing `POW`
  module that blinks after five seconds and disappears after eight.
- Collect `POW` for ten seconds of double firing speed with wider hollow
  shots and normal damage per hit. Another pickup refreshes the timer.
- A horizontal bar and remaining HP follow each target to the screen edges.
- Fighters at the back of each column show animated rocket exhaust.

### Changed

- Alien ships steer toward nearby vulnerable fighters. Recapture forms
  a 10-HP containment ship beside the captor, preserving the full reward.
- Scale HP with hull area, reinforce the three largest sizes and reduce
  normal HP variation from ±15% to ±5%. Larger containment ships use their
  regular HP curve from the start. The two largest sizes release 6 and 8 fighters.
- Below 15 fighters, +1 recovery ships have 5 or 10 HP and appear in about
  54.4% of waves, with at most two skipped waves. At 35 fighters, `SHIPS`
  blinks and new containment arrivals stop until the fleet drops below 35.
  Reinforcements already in play can still take the fleet above 35.
- Award 10 points per initial alien HP. The default Top 10 ranges from
  3000 to 9000 points. Existing saved scores stay unchanged.
- Enlarge player fighters by 10% and smooth their contours without changing
  formation spacing or collision sizes. Lower the pitch of ship explosions.
- Show the briefing's `NEW GAME` prompt after defeats outside the Top 10.

### Fixed

- Keep hostile energy orbs visible in front of enemy hulls and cockpits.
- Stabilize HP bar edges and digit spacing at fractional display scales.

## 1.3.0 - 2026-11-17

### Added

- Alien ships fire small energy globes with animated electric discharges and
  oblique parabolic trajectories. Local impact discharges destroy more nearby
  fighters on centered hits and fewer on grazing hits.
- Enemy firing is active from the start, with repeat-fire frequency gradually
  reaching its full cadence over the first minute.
- Ships with two alien pilots launch two globes simultaneously.

## 1.2.5 - 2026-11-16

### Fixed

- Apply the default UI font at runtime so fresh-checkout imports do not fail
  GitHub build validation before the bundled font has been imported.

## 1.2.4 - 2026-11-16

### Changed

- Use bundled Share Tech Mono for all text, including HP, rewards, Help readouts,
  leaderboard scores, pause and defeat; preserve the seven-segment counters.
- Add a small gap after the automatic-fire instruction beneath the leaderboard.
- Keep formation spacing constant at every fleet size; cap rows at 18 columns
  to fit the course without compressing fighters.
- Blink the PAUSED message every half second while gameplay stays frozen.

### Fixed

- Keep fighters at their original visible size above 24 ships.
- Reject empty or spaces-only names in Top 10 entry, flashing the name field
  once without saving or leaving the screen.

## 1.2.3 - 2026-11-14

### Fixed

- Complete the menu footer with an aligned, clickable copyright linking to
  massimobarbieri.it. Keep only audio controls at the bottom during gameplay
  and pause.

## 1.2.2 - 2026-11-14

### Fixed

- Use Godot's embedded Open Sans SemiBold for HUD, briefing, demo and target
  labels on both Windows and Web, removing dependence on installed system fonts.

## 1.2.1 - 2026-11-14

### Fixed

- Keep briefing text clear of page navigation when Web fallback fonts have
  taller line metrics than the Windows fonts.

## 1.2.0 - 2026-11-14

### Added

- Clickable HUD version linking to the approved project repository, captured
  with build identity for future Windows and Web exports.

## 1.1.0 - 2026-11-14

### Added

- GitHub Actions releases on Linux, triggered by stable version tags or manually
  for an existing tag, with automated checks, Web/Windows ZIPs and checksums.
- Optional Linux support for the shared bootstrap, validation, export and launch
  scripts using the pinned standard engine and existing export presets.
- Local Top 10 with fictional starting pilots, uppercase keyboard/arcade name
  entry and a triumphant chiptune loop for qualifying scores.
- GNU GPL version 3 or later licensing for source, documentation and original
  assets; Windows and Web packages include project, engine and third-party
  notices, source-access information and build identity.
- Linked Web license page and appropriate text/JSON MIME types in local hosting.
- Briefing and gameplay screenshots in README.

### Changed

- Blink only the freed fighter's HELP! sign, keeping its ship and reward visible.
- Show the Top 10 and How to Play keys in the left column during the demo,
  keeping the version visible and hiding the silent demo's volume controls.
- Refine briefing spacing and typography, keep the start prompt in the left
  column only, and bracket `[ARROWS]` in briefing/demo hints.
- Qualifying defeats open name entry after three seconds or Enter/Space;
  confirming returns to the demo with the updated leaderboard.
- Show only the application version when Git identity or a valid exported build
  snapshot is unavailable, without an extra suffix.

### Fixed

- Freed fighters become recapturable as soon as the HELP! blinking starts at
  five seconds, without an additional five-second protection period.

## 1.0.0 - 2026-11-14

### Added

- Initial versioned release of the existing Pocket Invasion prototype, with
  Windows and Web export scripts, endless formation combat, collectible fighters,
  LCD artwork, briefing, animated instructions and synthesized audio.
- Application version and short source commit in the lower-left HUD, with the
  full hash available in a tooltip. Development builds identify local changes
  with `modified`; exports bundle their build identity and run without Git.
- Release rules based on cumulative changes since the applicable version tag.

### Changed

- Raised the volume slider and mute button to make room for the version display.
