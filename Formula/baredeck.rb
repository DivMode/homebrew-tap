# Written by .github/workflows/baredeck.yml from the v0.7.22 release; edit the workflow, not this file.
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
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.22/baredeck-0.7.22-aarch64-apple-darwin.tar.gz"
      sha256 "9d992244a7ed20588c6a1929e39937ad2191584ef4a6fa2e09ad181678fa8aed"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.22/baredeck-0.7.22-x86_64-apple-darwin.tar.gz"
      sha256 "2f5fd3f5c3e86e8ca1f8f22209b8218739e8bbacb86a6b6ea9faef333f600672"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.22/baredeck-0.7.22-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8f888b85e41c73343a70e3d4e2cfe31c0dc03f5ba697b41b3edd547655624404"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.22/baredeck-0.7.22-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "165f10afe3556d9150677f6dde6870b8d092b9b67b5d6657960af261b5ad919a"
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
