# Written by .github/workflows/baredeck.yml from the v0.7.1 release; edit the workflow, not this file.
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
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.1/baredeck-0.7.1-aarch64-apple-darwin.tar.gz"
      sha256 "22231f7c040ec968bf8d744917f46eefb1585cc19fbc4d2dd980ac40855ef6c6"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.1/baredeck-0.7.1-x86_64-apple-darwin.tar.gz"
      sha256 "d8870f3ac0e7c26d4a3c3f4603f4beedaa22800286bf33301064dbd9709badd3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.1/baredeck-0.7.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a6d0ddef7e0bb1510d974918ad68a38d0009ea9ee1b92d512216d771dde7dafb"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.1/baredeck-0.7.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dce7bd66c25ad9320ac6776d9762c25c75b4c37a9c2abcafe3b584936b415b3a"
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
