# Written by .github/workflows/baredeck.yml from the v0.7.9 release; edit the workflow, not this file.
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
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.9/baredeck-0.7.9-aarch64-apple-darwin.tar.gz"
      sha256 "fa1a87c1be6a7eacd08afbc07de369ca0bccd7ec58cacdb4bdc41c754dd58595"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.9/baredeck-0.7.9-x86_64-apple-darwin.tar.gz"
      sha256 "6127f299491837202bd067918b137be6924816c47736782c0fafc95377159000"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.9/baredeck-0.7.9-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "49f6418fe01f812d1295d4c52025430ef43caebab7f22fc1e89198bc4877afc2"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.9/baredeck-0.7.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1cb0c2927559528ce0ca9ba7397eccd7048b7377e9cf93f26ae7835c8d9a8cff"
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
