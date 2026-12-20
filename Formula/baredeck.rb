# Written by .github/workflows/baredeck.yml from the v0.7.21 release; edit the workflow, not this file.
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
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.21/baredeck-0.7.21-aarch64-apple-darwin.tar.gz"
      sha256 "978aaba5a88a7f00c8a511c842d8cf96e2b35b6040e6a4c9468811f9e80678ca"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.21/baredeck-0.7.21-x86_64-apple-darwin.tar.gz"
      sha256 "7e47130ca032e326a796f5f3aa21431e65e06b063a889fea0f9a6ce006a46606"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.21/baredeck-0.7.21-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d3e79fd2d93e61018c2fd57a49d28ba0d394192f5a39d0b18898d6573b7d52c2"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.21/baredeck-0.7.21-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "542bb396aff9b55fad5c7b11a19fc2779db676e78122143f75c644bd847fd70b"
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
