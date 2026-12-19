# Written by .github/workflows/baredeck.yml from the v0.7.19 release; edit the workflow, not this file.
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
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.19/baredeck-0.7.19-aarch64-apple-darwin.tar.gz"
      sha256 "1b3c92426c7a4e0b50816fc7468db507500b395ef7d038a3cdeb4ef8b4d69e24"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.19/baredeck-0.7.19-x86_64-apple-darwin.tar.gz"
      sha256 "05c4ec59b44c9e80a6852909b3df0a93f5d28216ea51ba7daa1ec59769ded648"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.19/baredeck-0.7.19-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e6093309c33b916790ae5270992b4b980b5cbfc27d7aaf01a6616b21f817d2c5"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.19/baredeck-0.7.19-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "30ae30eb0651dd6930ddd503f18a93697c07c3cf4d29a6d3b342fb284ef6090e"
    end
  end

  def install
    bin.install "baredeck"
    # BareDeck's own plugins, which it installs into the plugins folder
    # when it opens. Archives from before BareDeck shipped them have none.
    pkgshare.install "plugins" if File.directory?("plugins")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/baredeck --version")
  end
end
