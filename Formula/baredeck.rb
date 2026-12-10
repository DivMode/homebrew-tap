# Written by .github/workflows/baredeck.yml from the v0.7.10 release; edit the workflow, not this file.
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
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.10/baredeck-0.7.10-aarch64-apple-darwin.tar.gz"
      sha256 "c726293d11176d251dd85fd81aef99b21a7299beec1893ee1ee9ab3677e593e5"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.10/baredeck-0.7.10-x86_64-apple-darwin.tar.gz"
      sha256 "4abfe9710b59a6864e59795e7f1a0ef228d10375f8db44859f8d01ef9a95e501"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.10/baredeck-0.7.10-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d2ee173fcd5acb2175eab21ea4120a84f853a5aa001811fa73e5da1d9b4a7e9b"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.10/baredeck-0.7.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f86d0175077b1db624a1c0be2bb4dae47a0b1ae6c7cdfafe659de4322a7e9401"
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
