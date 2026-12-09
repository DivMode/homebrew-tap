# Written by .github/workflows/baredeck.yml from the v0.7.2 release; edit the workflow, not this file.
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
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.2/baredeck-0.7.2-aarch64-apple-darwin.tar.gz"
      sha256 "ca25f3c93328b61939e5c6b0d295f76c56eaaa72ff80008eb68e9dc76ec0ee6a"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.2/baredeck-0.7.2-x86_64-apple-darwin.tar.gz"
      sha256 "96a382d6acc5889a6b219c6a29b3add12439e92e2e79159201f353c380bf8fbc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.2/baredeck-0.7.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b0c492cabe7ab8219936c2812a7d611839ef19b58b0293e2bbee20f9e1455c93"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.2/baredeck-0.7.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b0284d1779e30bdbd2e8d45bd777dd56510d0196b3a5b434204c31caaa52b131"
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
