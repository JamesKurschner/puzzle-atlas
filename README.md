# Puzzle Nook (working title)

An offline, single-player iOS puzzle collection. Crossword is the flagship, and the
app is built so new games plug in with one view and one catalog entry.

**Games in v1**

| Game | What it is | Content |
|---|---|---|
| Crossword | Free-form crossword with a custom keyboard, Check and letter hints | Generated on device from 340+ original clues |
| Word Seek | Themed word search (drag to circle) | Generated from the same word list, 12 themes |
| Sudoku | 9×9 with notes, mistakes counter, digit counts | Generated, always a single solution |
| Pixel Logic | Picture-logic grid (5×5 to 10×10) with fill/X modes | Generated, always solvable without guessing |
| Lights Off | Toggle-the-neighbours puzzle | Generated, always solvable |

Every game has Easy / Medium / Hard, unlimited numbered levels, and a **daily puzzle**
(the same for everyone on a given date). The hub shows a daily streak, solved count and hints.

**Money:** rewarded video ads give 3 hints, interstitial ads show at most every 3rd
finished puzzle and at least 2 minutes apart, and a **Remove Ads** in-app purchase
turns interstitials off (optional reward videos stay).

No servers, no paid art (icons are Apple SF Symbols), no accounts.

---

## Project layout

```
project.yml                 XcodeGen spec (creates PuzzleNook.xcodeproj)
Packages/PuzzleKit/         Pure-Swift puzzle engines + tests (runs on Mac or Linux)
App/
  PuzzleNookApp.swift       App entry
  Core/GameCatalog.swift    The list of games  <- add new games here
  Core/ProgressStore.swift  Levels, best times, dailies, streak, hints (on device)
  Hub/                      Home screen, game detail, settings
  Shared/GamePlayView.swift Hosts any game: timer, hints, completion card, ad breaks
  Games/<Game>/             One folder per game
  Monetization/             AdMob (rewarded + interstitial + consent) and StoreKit 2
  Resources/                App icon, accent color, privacy manifest, StoreKit test file
.github/workflows/ios.yml   CI: runs puzzle tests and builds the app on a Mac runner
```

## Build it

You need a Mac with Xcode 16 or newer.

```bash
brew install xcodegen
xcodegen                    # creates PuzzleNook.xcodeproj
open PuzzleNook.xcodeproj
```

Pick an iPhone simulator and press Run. Swift Package Manager downloads the
Google Mobile Ads and UMP packages on first open. Google's **test** ad ids are
already set, so test ads appear in the simulator. The scheme uses
`App/Resources/Products.storekit`, so "Remove Ads" can be bought in the simulator
without App Store Connect.

No Mac? Push this folder to a GitHub repository: the included workflow builds the
app on GitHub's macOS runners. You still need a Mac (or a cloud Mac) to sign and
upload to the App Store.

Run the puzzle-engine tests anywhere Swift is installed:

```bash
cd Packages/PuzzleKit && swift test
```

## Before release

1. **Signing:** set `DEVELOPMENT_TEAM` in `project.yml` (your Team ID) and change
   `PRODUCT_BUNDLE_IDENTIFIER` if you want a different bundle id.
2. **AdMob:** create an AdMob account and an iOS app, then replace the test ids in
   `App/Monetization/AdConfig.swift` and `GADApplicationIdentifier` in `project.yml`.
   Add Google's full SKAdNetwork id list to `SKAdNetworkItems`.
   In AdMob > Privacy & messaging, create a GDPR message and an IDFA explainer
   (the app already shows them through Google's UMP SDK).
3. **In-app purchase:** in App Store Connect create a Non-Consumable with id
   `com.puzzlenook.app.removeads` (or change `StoreManager.removeAdsID`).
4. **App Store privacy label:** declare the data the Google Mobile Ads SDK collects
   (see Google's "Data disclosure" page). The app itself collects nothing.
5. Pick the final name and icon. "Puzzle Nook" and the icon are placeholders;
   check the name is free on the App Store first.

## Add a new game

1. Write the generator in `Packages/PuzzleKit` (take a `seed` and a `Difficulty`,
   use `SeededRandom` so a seed always gives the same puzzle) and add a test.
2. Add `App/Games/MyGame/MyGameView.swift`:

   ```swift
   struct MyGameView: View {
       let request: PuzzleRequest
       var body: some View {
           PuzzleLoader(request: request, generate: { MyGenerator.generate(seed: $0, difficulty: $1) }) {
               MyBoard(puzzle: $0)   // call actions.solved() when done, use HintButton { ... } for hints
           }
       }
   }
   ```
3. Add one `GameInfo(...)` entry to `GameCatalog.all`. The hub, daily row,
   levels, timer, hints, streaks and ads all work automatically.

Good candidates for the next batch: word ladder, anagram/word wheel, kakuro,
killer sudoku, number-link paths, bridges, minesweeper-style logic, slide puzzle,
memory match, maze, mini crossword (5×5), cryptogram.

## Crossword content

Clues live in `Packages/PuzzleKit/Sources/PuzzleKit/Crossword/WordBankData.swift`
as `WORD|Clue|Category` lines, all written originally for this app. More words mean
denser, more varied crosswords; adding a few hundred more is the single best
content upgrade.

## Status

- Puzzle engines: compiled and tested on Swift 6.0 (Linux): 7 tests pass, covering
  determinism, crossword validity (no stray words, connected grid), unique sudoku
  solutions, logic-solvable picture puzzles and solvable light puzzles.
- iOS app (SwiftUI): written for iOS 17, **not yet compiled in Xcode**, because the
  first build was made on Linux. Expect a few small compile fixes on the first
  Xcode build; the GitHub workflow will show them too.
