# Written by .github/workflows/baredeck.yml from the v0.7.18 release; edit the workflow, not this file.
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
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.18/baredeck-0.7.18-aarch64-apple-darwin.tar.gz"
      sha256 "ae7a9231e7cbb6b711914de901ad37c299b03bdcedb82a403f0f0ec2740184ce"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.18/baredeck-0.7.18-x86_64-apple-darwin.tar.gz"
      sha256 "d791c6b82c3fb853018edbb6e0a0e715a7c84ee5fd410f07fa607fc934693123"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.18/baredeck-0.7.18-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2d5fadbe4521c7d6b1a65b2a4224298cc54e6950939e91e35e071b0358158444"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.18/baredeck-0.7.18-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7d2cb1554d82cec5b04da2c396597a267c07e793e5486436090936d94cd0b7bd"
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
