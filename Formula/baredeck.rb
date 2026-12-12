# Written by .github/workflows/baredeck.yml from the v0.7.15 release; edit the workflow, not this file.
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
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.15/baredeck-0.7.15-aarch64-apple-darwin.tar.gz"
      sha256 "2a63422eb2574e52207b78b4c22f7e48026fe964157db4e58c789f5d2b0bfd72"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.15/baredeck-0.7.15-x86_64-apple-darwin.tar.gz"
      sha256 "7c3f9a3c0e7386cac1219bc6cdc5a02fa0de8dc4058de1cc7b55098adc1fd72e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.15/baredeck-0.7.15-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "166f9add74786ec473259fcf254ba2109453e07928fb3addf931cd9e60aace05"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.15/baredeck-0.7.15-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f5028885f02081b4c340aba349de3afac7b9364a4c390ec7df779123c5feb725"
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
