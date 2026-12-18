# Puzzle Atlas (working title)

An offline, single-player iOS puzzle collection. Every game is an equal part of the
collection (the hub features a different "game of the day"), and new games plug in with
one view and one catalog entry.

**Games (16)**

| Category | Game | What it is |
|---|---|---|
| Logic | Pixel Logic | Shade squares to match row/column runs and reveal a picture |
| Logic | Mine Field | Numbers count neighbouring mines; open every safe square |
| Logic | Sun & Moon | Binary grid: balance each row/column, no three in a row |
| Logic | Star Fields | One star per row, column and colored field; stars never touch |
| Logic | Lights Off | Each tap flips a light and its neighbours |
| Words | Crossword | Free-form crossword from 360 original clues |
| Words | Word Seek | Themed word search (12 themes) |
| Words | Scramble | Unjumble five words, clue available |
| Words | Code Breaker | Cryptogram: crack a letter-swap code |
| Numbers | Sudoku | 9×9 with notes and digit counts |
| Numbers | Slide Tiles | 3×3 to 5×5 sliding number puzzle |
| Numbers | Number Trail | Fill 1 to N so each number touches the next |
| Numbers | Target Number | Combine numbers with + − × ÷ to hit the target |
| Quick Play | Color Sort | Pour balls between tubes until each holds one color |
| Quick Play | Pairs | Memory match with 24 picture cards |
| Quick Play | Maze Runner | Swipe a ball through a generated maze |

**The journey (Puzzle Atlas theme):** every solved puzzle stamps the player's passport
(daily puzzles give 2 stamps, the first time). Stamps move the player along a 25-stop world
tour, from Lisbon to Antarctica, and each new destination opens with a postcard fact. The
passport shows every stamp, so trying all the games fills it faster. Stops and facts live
in `Packages/PuzzleKit/Sources/PuzzleKit/Atlas/Atlas.swift`.

All puzzles are generated on the device and checked by tests: sudoku and Sun & Moon
always have exactly one answer, Pixel Logic never needs guessing, slide and light
puzzles are always solvable, Mine Field always starts with a safe opening.

Every game has Easy / Medium / Hard, unlimited numbered levels, and a **daily puzzle**
(the same for everyone on a given date). The hub shows a daily streak, solved count and hints.

**Money:** rewarded video ads give 3 hints, interstitial ads show at most every 3rd
finished puzzle and at least 2 minutes apart, and a **Remove Ads** in-app purchase
turns interstitials off (optional reward videos stay).

No servers, no paid art (icons are Apple SF Symbols), no accounts.

---

## Project layout

```
project.yml                 XcodeGen spec (creates PuzzleAtlas.xcodeproj)
Packages/PuzzleKit/         Pure-Swift puzzle engines + tests (runs on Mac or Linux)
App/
  PuzzleAtlasApp.swift       App entry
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
xcodegen                    # creates PuzzleAtlas.xcodeproj
open PuzzleAtlas.xcodeproj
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
   `com.puzzleatlas.app.removeads` (or change `StoreManager.removeAdsID`).
4. **App Store privacy label:** declare the data the Google Mobile Ads SDK collects
   (see Google's "Data disclosure" page). The app itself collects nothing.
5. Pick the final name and icon. "Puzzle Atlas" and the icon are placeholders;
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

Good candidates for the next batch: word ladder, word wheel, kakuro, killer sudoku,
number-link paths, bridges, cryptogram, mini 5×5 crossword, tangram-style shapes,
number merge, solitaire-style card patience, block-fit puzzles.

## Crossword content

Clues live in `Packages/PuzzleKit/Sources/PuzzleKit/Crossword/WordBankData.swift`
as `WORD|Clue|Category` lines, all written originally for this app. More words mean
denser, more varied crosswords; adding a few hundred more is the single best
content upgrade.

## Status

- Puzzle engines: compiled and tested on Swift 6.0 (Linux): 19 tests pass, covering
  every game's generator (determinism, validity, unique or guaranteed solutions).
- iOS app (SwiftUI): builds on GitHub's macOS runners. Every push also launches the app
  in an iPhone simulator and screenshots the hub and every game to the `ci-screenshots`
  branch.
