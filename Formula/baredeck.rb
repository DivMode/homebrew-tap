# Written by .github/workflows/baredeck.yml from the v0.7.4 release; edit the workflow, not this file.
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
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.4/baredeck-0.7.4-aarch64-apple-darwin.tar.gz"
      sha256 "5709058cf73f849c5d7bf1ad7c5ad87aee6457852edcfb260e5e935e8cba6288"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.4/baredeck-0.7.4-x86_64-apple-darwin.tar.gz"
      sha256 "abc15aa23bc713cce7f24339ea83f1c696639d7fb0fded63810d8d2029a4287d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.4/baredeck-0.7.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c21560df70bce91e5f22619747171ea5334a856bf94d7030264f3a1cad4aac69"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.4/baredeck-0.7.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b0781324f6b572b03b6245d7e91c0f8059465207fdc4c4b2d942638d9820a780"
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
