# Written by .github/workflows/baredeck.yml from the v0.6.2 release; edit the workflow, not this file.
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
      url "https://github.com/DivMode/baredeck/releases/download/v0.6.2/baredeck-0.6.2-aarch64-apple-darwin.tar.gz"
      sha256 "7eaeb397ff8410f8c72e3819edeefb018743b8e9565b7eeb83634304ac0f35c2"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.6.2/baredeck-0.6.2-x86_64-apple-darwin.tar.gz"
      sha256 "6c0bb6f5bdb1145049e53f7273d5f2b1cf2c0fb650db487f2d59103ed6e4bc20"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.6.2/baredeck-0.6.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "42c73732d25d71f4aa11e0c0fe29fbb2110ed2c6477d182bcdc41f4888935d4b"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.6.2/baredeck-0.6.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7295f8a632bde88ab71e5ccc3e3ad99fd604ad8951425270cdc8bfac1f6c14e0"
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
