# DivMode Homebrew tap

```sh
brew trust --tap divmode/tap   # Homebrew loads casks and formulae only from taps you trust
brew install --cask divmode/tap/baredeck   # macOS
brew install divmode/tap/baredeck          # Linux
```

| Name | What it is |
| ---- | ---------- |
| `baredeck` | [BareDeck](https://github.com/DivMode/baredeck): live T3 Code state on a Stream Deck MK.2. On macOS a cask that installs `BareDeck.app` in `/Applications`; on Linux a formula. |

BareDeck is signed but not notarized, so macOS blocks its first launch after
the cask installs it: allow it once in System Settings, Privacy & Security,
"Open Anyway" ([Apple's instructions](https://support.apple.com/en-us/102445)).
Upgrades keep that approval, because Homebrew carries it over when the new app
is signed by the same identity.

Casks and formulae here are written by this repository's workflows from each
project's GitHub releases; change the workflow, not the files it writes.

## Moving from the BareDeck formula on macOS

Before BareDeck 0.6.1's cask, macOS installed BareDeck as a formula, which kept
`BareDeck.app` inside Homebrew's prefix, out of sight of Finder, Launchpad and
Spotlight. Switch once:

```sh
brew uninstall --formula baredeck
brew install --cask divmode/tap/baredeck
```

Then open BareDeck from Applications. It points its login item at the new app
by itself.
