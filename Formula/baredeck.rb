# Written by .github/workflows/baredeck.yml from the v0.7.8 release; edit the workflow, not this file.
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
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.8/baredeck-0.7.8-aarch64-apple-darwin.tar.gz"
      sha256 "e2acb54b40b4393fa68ca48f1a736a5d469d0e5ba4240ef19855f7461814dee4"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.8/baredeck-0.7.8-x86_64-apple-darwin.tar.gz"
      sha256 "1c7ee5aebcf25021ee90c40ab9ce2f0adbfa4af2f6ce167a5cc471e8543a856b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.8/baredeck-0.7.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6b4e6b1ac638b1fafebb0fd09b5214978504953ed650bb5ed7986b5227c6d0a0"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.8/baredeck-0.7.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3bec70bfde34e2642843767828531928e7e42686adb1bc47bcb405aa542a7fbe"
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
