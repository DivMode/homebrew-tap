# Written by .github/workflows/baredeck.yml from the v0.7.3 release; edit the workflow, not this file.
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
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.3/baredeck-0.7.3-aarch64-apple-darwin.tar.gz"
      sha256 "0eefd7b894e526153415d07a53823a22b81c7aefc948cee4ed26b78d591a75b8"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.3/baredeck-0.7.3-x86_64-apple-darwin.tar.gz"
      sha256 "51e15dfdcf53daf99650bdf77ce12f2c110cc0fb5b51bdc600f7754c43325ca0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.3/baredeck-0.7.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "95227fff23507f1ca0c6619572cb4a0a244ac91922615bca3fff0b19c0953e07"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.3/baredeck-0.7.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c7049da35c85f447d7ece2d49787147f4f894c1ca60122503649c5f5a399b48c"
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
