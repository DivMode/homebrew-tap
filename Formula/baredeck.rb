# Written by .github/workflows/baredeck.yml from the v0.7.0 release; edit the workflow, not this file.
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
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.0/baredeck-0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "330f645585a1ee25301c99e4ae4f634c9c432d1662028d2988b398f8ae9ddecc"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.0/baredeck-0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "0f9c73b9a04376e1427533e9f1a9e6f5a1eeb54492fbb6fe9bb5c32e08a227df"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.0/baredeck-0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "24bd6bb680438a9d05b340906db2a22091e2900d29adea4aa6a610b630c0b128"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.0/baredeck-0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7fd26b80687bcd847dc8fa561572cc985080808f089243bab945bb86ff381ff5"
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
