# Written by .github/workflows/baredeck.yml from the v0.7.5 release; edit the workflow, not this file.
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
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.5/baredeck-0.7.5-aarch64-apple-darwin.tar.gz"
      sha256 "57eba6a0bc18ddacf6819c19a8e891b04cf50829f0b693964d6076b4ef5460e4"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.5/baredeck-0.7.5-x86_64-apple-darwin.tar.gz"
      sha256 "04426845aecd405885e0ee607fa5fa98ce137197e24f45078d386340bbb65243"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.5/baredeck-0.7.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bbb57bb268392bdda57d40812ffb40e8836bee0a38e48ebd9da218e6cee7767b"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.5/baredeck-0.7.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2948431e5a3fa647b5ec92fd83194e0380d7c8cedda107dcdcd266b370774f37"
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
