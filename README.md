# Alias with Ali

A party word-guessing game for iOS. Teams take turns explaining words to each other against the clock — without saying the word itself, its parts, translations or cognates, and without gestures. Ali, an alien mascot, reacts to every guess and skip.

[**Download on the App Store**](https://apps.apple.com/lt/app/alias-w-ali-guess-the-word/id6751412417)

## Features

- **2+ teams** with auto-generated, language-aware team names
- **Configurable rules:** round time (1–60 min), points to win (50–5000), optional −1 penalty for skipped words
- **Three difficulty levels** that can be combined: Easy, Medium, Hard
- **5 languages**, both UI and word lists:

  | Language   | Words  |
  |------------|--------|
  | English    | ~11,000 |
  | Russian    | ~8,000 |
  | Ukrainian  | ~7,600 |
  | Belarusian | ~7,600 |
  | Polish     | ~6,200 |

- **Swipe or tap:** swipe the card right for “guessed”, left for “skip”
- **Turn review:** after the timer runs out, the explaining team answers one last word, then everyone can fix mistakes before points are counted
- Countdown before each turn, sound effects, haptics, background music, Lottie animations

## How a game goes

1. **Home** — set round time, points to win, skip penalty
2. **Teams** — add or remove teams (minimum 2)
3. **Words** — pick one or more difficulty levels
4. **Preparing** — scoreboard, shows whose turn it is
5. **Round** — explain as many words as possible before time runs out
6. **Review** — tap a word to flip guessed / skipped, then confirm
7. Repeat until a team reaches the target after a full cycle of turns (a tie for first place plays on) → **Final** screen

## Tech stack

- Swift 5, SwiftUI, Observation (`@Observable`)
- iOS 17+
- [Lottie](https://github.com/airbnb/lottie-ios) 4.5 via Swift Package Manager
- String Catalog (`Localizable.xcstrings`) for UI localization
- Background music is AAC (`.m4a`); the audio session is `.ambient`, so the game doesn't stop music from other apps
- No backend, no accounts, no analytics — everything runs on device

## Project structure

```
AliasApp/
├── App/                     # @main entry point, environment wiring
├── 1. Models/               # AppLanguage, Team, WordsSet, RoundWord + JSON loaders
├── 2. Views/                # One file per screen, in navigation order
│   └── Components & Extns/  # Header, BigButton, Stepper, Toggle, etc.
├── 3. Managers/             # Game state and services
│   ├── GameManager          # Orchestrates a game: turns, scoring, game over
│   ├── TeamsManager         # Teams, current team, default names
│   ├── WordsManager         # Word pool for the current game
│   ├── RoundManager         # Round number, round time, points to win
│   ├── RoundWordsStorage    # Words guessed/skipped in the current turn
│   ├── NavigationCoordinator# NavigationStack path
│   └── AudioManager         # Music, SFX, haptics
└── Resources/
    ├── Words/               # words_free_<lang>.json — word sets per difficulty
    ├── Team names/          # teams_<lang>.json
    ├── Lotties/             # Ali animations, confetti
    ├── Sounds/
    └── Assets.xcassets/     # Colors, icons, images
Localizable.xcstrings        # UI strings for all languages
```

State lives in `@Observable` managers injected through `.environment(...)`. Navigation is a single `NavigationStack` driven by `NavigationCoordinator`.

## Build & run

Requirements: Xcode 16+, iOS 17+ simulator or device.

```bash
git clone https://github.com/lianksan/alias-with-ali.git
cd alias-with-ali
open Alias.xcodeproj
```

Xcode resolves the Lottie package automatically. Select the **Alias** scheme and run. To run on a device, set your own signing team in *Signing & Capabilities*.

## Adding a language

1. Add `words_free_<code>.json` to `Resources/Words/`. Format:
   ```json
   [
     { "title": "Easy", "example": "Actor, cat, honey", "icon": "sun.max.fill", "words": ["actor", "cat", "honey"] }
   ]
   ```
   `icon` is an SF Symbol name.
2. Add `teams_<code>.json` to `Resources/Team names/` — a flat array of strings.
3. Add the language to `Localizable.xcstrings` and translate the UI strings.
4. Add a case to `AppLanguage` (`AliasApp/1. Models/AppLanguage.swift`). The raw value is the language code and must match the `<code>` in the file names above. Add its `displayName` in the `switch` — the language's own name, shown in the header and the language list. The compiler flags that `switch` if you forget it. The case order is the order in the language list. The list, the header, the locale and the word and team-name loading all follow from `AppLanguage`, so nothing else needs changing.

## Author

Pavel Liankevich — [buymeacoffee.com/lenkevich](https://buymeacoffee.com/lenkevich)
