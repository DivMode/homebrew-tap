# Written by .github/workflows/baredeck.yml from the v0.7.6 release; edit the workflow, not this file.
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
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.6/baredeck-0.7.6-aarch64-apple-darwin.tar.gz"
      sha256 "e55d4e4f7be24fa0c203de327908cb46b058ad748386c169be2a1fb94bd27825"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.6/baredeck-0.7.6-x86_64-apple-darwin.tar.gz"
      sha256 "b6c7900999251c3f9942cff573f2c7415c45ba62faf53f34665b7142e6d0dfa0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.6/baredeck-0.7.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fba4ae79e3fa241a2cf21c89920525966924c70cc6fdae411e4ef5b56957474a"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.6/baredeck-0.7.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8117163fe9199b5131c9e03beec5e3b0c5e6d2ee8a4870ef5a084e5ab44ca0ad"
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
