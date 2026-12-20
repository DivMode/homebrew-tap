# Written by .github/workflows/baredeck.yml from the v0.7.20 release; edit the workflow, not this file.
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
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.20/baredeck-0.7.20-aarch64-apple-darwin.tar.gz"
      sha256 "f995e90a233e18dc8d249b307ec7d974473f57997a9ad5ccdcb82558f49da259"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.20/baredeck-0.7.20-x86_64-apple-darwin.tar.gz"
      sha256 "e93ca9682d99576fba6c6d6d94e97be3410c2f07ed9ba83834c5123331ee3404"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.20/baredeck-0.7.20-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d3cfa6d7fcddbbc191f7f42bc19f6577f5a6db991a2fa42f320d54a920b293e5"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.20/baredeck-0.7.20-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "224eed553b39f52586343d19845debd78eb04f42576ea87c7b232388ae3a3827"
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
