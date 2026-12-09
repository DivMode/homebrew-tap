# Written by .github/workflows/baredeck.yml from the v0.7.7 release; edit the workflow, not this file.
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
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.7/baredeck-0.7.7-aarch64-apple-darwin.tar.gz"
      sha256 "7c9a6e925994a2d870fe3a06670858afe22bf173878187ea78ec95e058ba35c1"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.7/baredeck-0.7.7-x86_64-apple-darwin.tar.gz"
      sha256 "546d5e7a51eb881b2a15648af87bb0f293ff5d4a69efa9e06f391bd07ef9a7f4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.7/baredeck-0.7.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "492ce34a9d294d6b24cdeb30984a634216feaf2ec28e8eb4912674a13e5d83f3"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.7/baredeck-0.7.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "70827d9c7f4d270f9261603134739f85d7b151f8274b541054b06493e0ec2988"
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
