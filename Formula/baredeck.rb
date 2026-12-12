# Written by .github/workflows/baredeck.yml from the v0.7.12 release; edit the workflow, not this file.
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
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.12/baredeck-0.7.12-aarch64-apple-darwin.tar.gz"
      sha256 "00937ce079162fbe8425c7fdd6b58c543ee43f588c94d9a18a161950a96c2a46"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.12/baredeck-0.7.12-x86_64-apple-darwin.tar.gz"
      sha256 "9e8dabb7e72e5b3054f826f3ad09e00ebdb1df5cff2a87a8e4adfa2d098aa98c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.12/baredeck-0.7.12-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "119c04b5f8c75ba644be393725d54b8e7c7f3deeb28402b25508d8ebb62ce5b5"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.12/baredeck-0.7.12-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e251d95fdfdd2cc4059a226e5c67487646d45aebbcc65add7a1cdff547ecd9d1"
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
