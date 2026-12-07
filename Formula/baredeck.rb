# Written by .github/workflows/baredeck.yml from the v0.6.1 release; edit the workflow, not this file.
# On macOS BareDeck is the cask: brew install --cask divmode/tap/baredeck
class Baredeck < Formula
  desc "Live T3 Code state on a Stream Deck MK.2"
  homepage "https://github.com/DivMode/baredeck"
  license any_of: ["MIT", "Apache-2.0"]

  # On macOS the formula is disabled, so an install from before the cask is
  # told where BareDeck went. It keeps the macOS archives because Homebrew
  # loads a formula for every system and refuses one without a url.
  on_macos do
    disable! date: "2026-12-06", because: "is a cask on macOS", replacement_cask: "divmode/tap/baredeck"

    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.6.1/baredeck-0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "13a8172e20e88ada5417820f42589aaec2d57bc5d2e0085ead9960a9c1f9339f"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.6.1/baredeck-0.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "7c524f74ccce4a50a42a7907c88774b12e0e4120d9fa96a881723208342ec6f3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.6.1/baredeck-0.6.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a2f31b5cf128483d9541f3e744e4c1ce535bd74f768ba84c7b2cb6766fff0d65"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.6.1/baredeck-0.6.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "26f77d5800cc0070d63d3d8e7e83d3953db936f88d459d365f2efbd87d0a5926"
    end
  end

  def install
    bin.install "baredeck"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/baredeck --version")
  end
end
