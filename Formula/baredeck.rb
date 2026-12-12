# Written by .github/workflows/baredeck.yml from the v0.7.17 release; edit the workflow, not this file.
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
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.17/baredeck-0.7.17-aarch64-apple-darwin.tar.gz"
      sha256 "05bdc6f36a9e6a1dabd1520ae5ab9657e3a1ea6902072319122fbdc3e8a16744"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.17/baredeck-0.7.17-x86_64-apple-darwin.tar.gz"
      sha256 "6ba4a012e612bb7f0db8344e21c341ee71ea4d3d1a93c51824fc648c2844ee77"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.17/baredeck-0.7.17-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d3e06155d1db8149075e46f0bf19fe26a03e3446db1e6865194ac44d459bfac7"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.17/baredeck-0.7.17-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9c2ec4d7089593029e05140ef7526ff75117def2dd6b9f701c8c3d2d3480b0b8"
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
