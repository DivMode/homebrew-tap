# Written by .github/workflows/baredeck.yml from the v0.7.11 release; edit the workflow, not this file.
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
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.11/baredeck-0.7.11-aarch64-apple-darwin.tar.gz"
      sha256 "3313df11650120dac745020854f1cbb6bb57ca948abd632300df683b9cd32ae7"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.11/baredeck-0.7.11-x86_64-apple-darwin.tar.gz"
      sha256 "6e6d2390f0cc6ac488632a5778ec17c27551452ce5d5000122d8435ac6a82290"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.11/baredeck-0.7.11-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d8a805bac93ba83208d12e7f89bb2bf07b01826faceb16b5d2b6d15ef39fedd6"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.11/baredeck-0.7.11-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ec7bb32ca139f0c48feff7c1d7fd8770dcf52650a3463549f25480d1264e056c"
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
